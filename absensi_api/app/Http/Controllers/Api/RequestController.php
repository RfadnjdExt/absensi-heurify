<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class RequestController extends Controller
{
    private const QUOTA = 12;

    private const TABLES = [
        'time-off' => 'time_off_requests',
        'shift-changes' => 'shift_change_requests',
    ];

    private function today(): CarbonImmutable
    {
        return CarbonImmutable::now((string) config('attendance.timezone', 'Asia/Jakarta'))->startOfDay();
    }

    private function now(): string
    {
        return CarbonImmutable::now('UTC')->format('Y-m-d H:i:s');
    }

    private function adminOnly(Request $request): void
    {
        abort_unless($request->user()->role === 'admin', 403, 'Khusus admin.');
    }

    private function staffOnly(Request $request): string
    {
        $role = (string) $request->user()->role;
        abort_unless(in_array($role, ['admin', 'atasan'], true), 403, 'Khusus admin dan atasan.');

        return $role;
    }

    private function contactRules(): array
    {
        return [
            'phone' => ['required', 'string', 'max:20', 'regex:/^[0-9+\- ]{8,20}$/'],
            'email' => ['required', 'email', 'max:255'],
        ];
    }

    private function messages(): array
    {
        return [
            'phone.required' => 'Nomor telepon wajib diisi.',
            'phone.regex' => 'Nomor telepon tidak valid.',
            'target_phone.required' => 'Nomor telepon rekan wajib diisi.',
            'target_phone.regex' => 'Nomor telepon rekan tidak valid.',
            'email.email' => 'Format email tidak valid.',
            'target_email.email' => 'Format email rekan tidak valid.',
            'letter.required' => 'Surat wajib dilampirkan.',
            'letter.uploaded' => 'Surat gagal diunggah. Ukuran maksimal 2 MB.',
            'letter.mimes' => 'Surat harus PDF, PNG, JPG, atau JPEG.',
            'letter.max' => 'Ukuran surat maksimal 2 MB.',
            'shift_date.after_or_equal' => 'Tanggal shift tidak boleh sudah lewat.',
            'start_date.after_or_equal' => 'Tanggal mulai tidak boleh sudah lewat.',
        ];
    }

    public function employees(Request $request): JsonResponse
    {
        return response()->json([
            'employees' => User::where('id', '!=', $request->user()->id)
                ->orderBy('name')
                ->get(['id', 'name', 'employee_id']),
        ]);
    }

    public function timeOffIndex(Request $request): JsonResponse
    {
        $user = $request->user();
        $year = $this->today()->year;
        $items = DB::table('time_off_requests')
            ->where('user_id', $user->id)
            ->orderByDesc('id')
            ->get(['id', 'start_date', 'end_date', 'days', 'reason', 'status']);
        $used = $items->where('status', 'approved')
            ->filter(fn ($r) => str_starts_with((string) $r->start_date, (string) $year))
            ->sum('days');

        return response()->json([
            'today' => $this->today()->format('Y-m-d'),
            'quota' => self::QUOTA,
            'used' => (int) $used,
            'phone' => $user->phone,
            'items' => $items->values(),
        ]);
    }

    public function timeOffStore(Request $request): JsonResponse
    {
        $data = $request->validate($this->contactRules() + [
            'start_date' => ['required', 'date_format:Y-m-d', 'after_or_equal:'.$this->today()->format('Y-m-d')],
            'days' => ['required', 'integer', 'min:1', 'max:'.self::QUOTA],
            'reason' => ['required', 'string', 'max:500'],
            'letter' => ['required', 'file', 'mimes:pdf,png,jpg,jpeg', 'max:2048'],
        ], $this->messages());

        $user = $request->user();
        $start = CarbonImmutable::parse($data['start_date']);
        $end = $start->addDays((int) $data['days'] - 1);
        if ($start->year !== $end->year) {
            return response()->json(['message' => 'Cuti tidak boleh melewati pergantian tahun. Ajukan terpisah.'], 422);
        }

        $active = DB::table('time_off_requests')
            ->where('user_id', $user->id)
            ->whereIn('status', ['pending', 'forwarded', 'approved'])
            ->get();
        foreach ($active as $row) {
            if (substr((string) $row->start_date, 0, 10) <= $end->format('Y-m-d')
                && substr((string) $row->end_date, 0, 10) >= $start->format('Y-m-d')) {
                return response()->json(['message' => 'Tanggal itu bentrok dengan pengajuan cuti lain.'], 422);
            }
        }
        $reserved = $active->filter(fn ($r) => str_starts_with((string) $r->start_date, (string) $start->year))->sum('days');
        if ($reserved + (int) $data['days'] > self::QUOTA) {
            $left = max(0, self::QUOTA - $reserved);

            return response()->json(['message' => "Jatah cuti tidak cukup. Sisa {$left} hari."], 422);
        }

        $path = $request->file('letter')->store('time-off-letters', 'local');
        abort_if($path === false, 500, 'Surat gagal disimpan.');

        DB::table('time_off_requests')->insert([
            'user_id' => $user->id,
            'phone' => $data['phone'],
            'email' => $data['email'],
            'start_date' => $start->format('Y-m-d'),
            'end_date' => $end->format('Y-m-d'),
            'days' => (int) $data['days'],
            'reason' => $data['reason'],
            'letter_path' => $path,
            'created_at' => $this->now(),
            'updated_at' => $this->now(),
        ]);
        $user->forceFill(['phone' => $data['phone']])->save();

        return response()->json(['message' => 'Pengajuan cuti terkirim, menunggu persetujuan atasan.'], 201);
    }

    public function shiftIndex(Request $request): JsonResponse
    {
        $items = DB::table('shift_change_requests as s')
            ->join('users as t', 't.id', '=', 's.target_user_id')
            ->where('s.user_id', $request->user()->id)
            ->orderByDesc('s.id')
            ->get(['s.id', 's.shift_date', 's.reason', 's.status', 't.name as target_name', 't.employee_id as target_employee_id']);

        return response()->json(['phone' => $request->user()->phone, 'items' => $items]);
    }

    public function shiftStore(Request $request): JsonResponse
    {
        $data = $request->validate($this->contactRules() + [
            'target_user_id' => ['required', 'integer', 'exists:users,id'],
            'target_phone' => ['required', 'string', 'max:20', 'regex:/^[0-9+\- ]{8,20}$/'],
            'target_email' => ['required', 'email', 'max:255'],
            'shift_date' => ['required', 'date_format:Y-m-d', 'after_or_equal:'.$this->today()->format('Y-m-d')],
            'reason' => ['required', 'string', 'max:500'],
        ], $this->messages());

        $user = $request->user();
        if ((int) $data['target_user_id'] === $user->id) {
            return response()->json(['message' => 'Pilih rekan lain, bukan diri sendiri.'], 422);
        }

        DB::table('shift_change_requests')->insert($data + [
            'user_id' => $user->id,
            'created_at' => $this->now(),
            'updated_at' => $this->now(),
        ]);
        $user->forceFill(['phone' => $data['phone']])->save();

        return response()->json(['message' => 'Pengajuan tukar shift terkirim.'], 201);
    }

    public function adminIndex(Request $request): JsonResponse
    {
        $role = $this->staffOnly($request);
        $visible = fn ($query) => $role === 'atasan' ? $query->where('r.status', '!=', 'pending') : $query;

        $timeOff = $visible(DB::table('time_off_requests as r'))
            ->join('users as u', 'u.id', '=', 'r.user_id')
            ->orderByDesc('r.id')->limit(100)
            ->get(['r.id', 'r.start_date', 'r.end_date', 'r.days', 'r.reason', 'r.status', 'r.phone', 'r.email',
                'r.letter_path as file', 'u.name', 'u.employee_id']);

        $shifts = $visible(DB::table('shift_change_requests as r'))
            ->join('users as u', 'u.id', '=', 'r.user_id')
            ->join('users as t', 't.id', '=', 'r.target_user_id')
            ->orderByDesc('r.id')->limit(100)
            ->get(['r.id', 'r.shift_date', 'r.reason', 'r.status', 'r.phone', 'r.email', 'r.target_phone', 'r.target_email',
                'u.name', 'u.employee_id', 't.name as target_name', 't.employee_id as target_employee_id']);

        $late = $role !== 'admin' ? [] : DB::table('late_reasons as r')
            ->join('users as u', 'u.id', '=', 'r.user_id')
            ->orderByDesc('r.id')->limit(100)
            ->get(['r.id', 'r.category', 'r.note', 'r.incident_time', 'r.created_at', 'r.proof_path as file',
                'u.name', 'u.employee_id']);

        return response()->json(['time_off' => $timeOff, 'shift_changes' => $shifts, 'late_reasons' => $late]);
    }

    public function decide(Request $request, string $kind, int $id): JsonResponse
    {
        $role = $this->staffOnly($request);
        $data = $request->validate(['status' => 'required|in:forwarded,approved,rejected']);
        $forwarding = $data['status'] === 'forwarded';
        abort_unless($role === ($forwarding ? 'admin' : 'atasan'), 403,
            $forwarding ? 'Hanya admin yang meneruskan.' : 'Hanya atasan yang memutuskan.');
        $table = self::TABLES[$kind];

        $row = DB::table($table)->where('id', $id)->first();
        abort_if($row === null, 404, 'Pengajuan tidak ditemukan.');
        if (! $forwarding && (int) $row->user_id === $request->user()->id) {
            return response()->json(['message' => 'Tidak bisa memutuskan pengajuan sendiri.'], 422);
        }
        if ($row->status !== ($forwarding ? 'pending' : 'forwarded')) {
            return response()->json(['message' => 'Status pengajuan sudah berubah. Muat ulang.'], 422);
        }

        DB::table($table)->where('id', $id)->update([
            'status' => $data['status'],
            'decided_by' => $forwarding ? null : $request->user()->id,
            'updated_at' => $this->now(),
        ]);

        return response()->json(['message' => [
            'forwarded' => 'Diteruskan ke atasan.',
            'approved' => 'Pengajuan disetujui.',
            'rejected' => 'Pengajuan ditolak.',
        ][$data['status']]]);
    }

    public function file(Request $request, string $kind, int $id)
    {
        if ($kind === 'late-reasons') {
            $this->adminOnly($request);
        } elseif ($this->staffOnly($request) === 'atasan') {
            abort_if(DB::table('time_off_requests')->where('id', $id)->value('status') === 'pending',
                403, 'Belum diteruskan admin.');
        }
        [$table, $column] = $kind === 'time-off'
            ? ['time_off_requests', 'letter_path']
            : ['late_reasons', 'proof_path'];
        $path = DB::table($table)->where('id', $id)->value($column);
        abort_if($path === null || ! Storage::disk('local')->exists($path), 404, 'File tidak ditemukan.');

        return Storage::disk('local')->response($path);
    }
}
