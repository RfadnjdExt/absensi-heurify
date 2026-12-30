<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Carbon\CarbonImmutable;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class CheckInController extends Controller
{
    private function isAdmin(): bool
    {
        return request()->user()?->role === 'admin';
    }

    private function seesGps(): bool
    {
        return $this->isAdmin();
    }

    private function allRecords(object $viewer): array
    {
        $fetch = fn (string $table) => DB::table($table.' as a')
            ->join('users as u', 'u.id', '=', 'a.user_id')
            ->orderByDesc('a.created_at')
            ->orderByDesc('a.id')
            ->limit(100)
            ->get(['a.*', 'u.name as owner_name', 'u.employee_id as owner_employee_id']);

        $present = function (array $payload, int $ownerId) use ($viewer): array {
            if ($ownerId !== (int) $viewer->id && ! $this->isAdmin()) {
                $payload['status'] = null;
                $payload['status_label'] = null;
                $payload['late_minutes'] = 0;
                unset($payload['late_reason'], $payload['mood'], $payload['message'], $payload['to_employee_id']);
            }

            return $payload;
        };

        $clocks = $fetch('attendances')->map(fn ($r) => $present(
            $this->recordPayload($r, $r->owner_name, $r->owner_employee_id), (int) $r->user_id));
        $quiet = $fetch('quiet_check_ins')->map(fn ($r) => $present(
            $this->quietPayload($r, $r->owner_name, $r->owner_employee_id), (int) $r->user_id));

        return $clocks->concat($quiet)->sortByDesc('time')->take(100)->values()->all();
    }

    private function tz(): string
    {
        return (string) config('attendance.timezone', 'Asia/Jakarta');
    }

    private function workStart(): string
    {
        return (string) config('attendance.work_start', '08:00');
    }

    private function tolerance(): int
    {
        return max(0, (int) config('attendance.tolerance_minutes', 10));
    }

    private function settings(): array
    {
        $start = CarbonImmutable::parse('2000-01-01 '.$this->workStart(), $this->tz());

        return [
            'work_start' => $this->workStart(),
            'tolerance_minutes' => $this->tolerance(),
            'deadline' => $start->addMinutes($this->tolerance())->format('H:i'),
            'timezone' => $this->tz(),
        ];
    }

    private function dayRange(string $today): array
    {
        $start = CarbonImmutable::parse($today.' 00:00:00', $this->tz())->setTimezone('UTC');

        return [$start->format('Y-m-d H:i:s'), $start->addDay()->format('Y-m-d H:i:s')];
    }

    private function statusFor(CarbonImmutable $utc, string $today): array
    {
        $local = $utc->setTimezone($this->tz());
        $start = CarbonImmutable::parse($today.' '.$this->workStart(), $this->tz());
        $deadline = $start->addMinutes($this->tolerance());

        if ($local->lessThanOrEqualTo($deadline)) {
            return ['status' => 'on_time', 'status_label' => 'Tepat Waktu', 'late_minutes' => 0];
        }

        return [
            'status' => 'late',
            'status_label' => 'Terlambat',
            'late_minutes' => max(1, (int) $start->diffInMinutes($local, true)),
        ];
    }

    private function recordPayload(object $row, string $name, string $employeeId): array
    {
        $utc = CarbonImmutable::parse((string) $row->created_at, 'UTC');
        $local = $utc->setTimezone($this->tz());
        $date = $local->format('Y-m-d');
        $status = $row->type === 'in'
            ? $this->statusFor($utc, $date)
            : ['status' => null, 'status_label' => null, 'late_minutes' => 0];

        return array_merge([
            'id' => $row->id,
            'type' => $row->type,
            'name' => $name,
            'employee_id' => $employeeId,
            'time' => $utc->toIso8601String(),
            'time_wib' => $local->format('H:i'),
            'date' => $date,
            'date_label' => $local->format('d/m/Y'),
            'latitude' => $this->seesGps() && ($row->latitude ?? null) !== null ? (float) $row->latitude : null,
            'longitude' => $this->seesGps() && ($row->longitude ?? null) !== null ? (float) $row->longitude : null,
            'late_reason' => $row->type === 'in' ? $this->lateReasonFor((int) $row->id) : null,
        ], $status);
    }

    private function lateReasonFor(int $attendanceId): ?array
    {
        $reason = DB::table('late_reasons')->where('attendance_id', $attendanceId)->first();

        return $reason ? [
            'category' => $reason->category,
            'note' => $reason->note,
            'incident_time' => $reason->incident_time,
        ] : null;
    }

    private function quietPayload(object $row, string $name, string $employeeId): array
    {
        $utc = CarbonImmutable::parse((string) $row->created_at, 'UTC');
        $local = $utc->setTimezone($this->tz());
        $date = $local->format('Y-m-d');

        return array_merge([
            'id' => $row->id,
            'type' => 'quiet_check_in',
            'name' => $name,
            'employee_id' => $row->employee_id ?: $employeeId,
            'to_employee_id' => $row->to_employee_id,
            'mood' => $row->mood,
            'message' => $row->message,
            'time' => $utc->toIso8601String(),
            'time_wib' => $local->format('H:i'),
            'date' => $date,
            'date_label' => $local->format('d/m/Y'),
            'latitude' => $this->seesGps() && ($row->latitude ?? null) !== null ? (float) $row->latitude : null,
            'longitude' => $this->seesGps() && ($row->longitude ?? null) !== null ? (float) $row->longitude : null,
        ], $this->statusFor($utc, $date));
    }

    private function todayRows(int $userId, string $today): array
    {
        [$from, $to] = $this->dayRange($today);

        return DB::table('attendances')
            ->where('user_id', $userId)
            ->where('created_at', '>=', $from)
            ->where('created_at', '<', $to)
            ->orderBy('id')
            ->get()
            ->all();
    }

    private function todaySummary(object $user, array $rows, string $today): array
    {
        $clockIn = null;
        $clockOut = null;
        foreach ($rows as $row) {
            if ($row->type === 'in' && $clockIn === null) {
                $clockIn = $row;
            }
            if ($row->type === 'out') {
                $clockOut = $row;
            }
        }

        $clockInPayload = $clockIn ? $this->recordPayload($clockIn, $user->name, $user->employee_id) : null;
        $clockOutPayload = $clockOut ? $this->recordPayload($clockOut, $user->name, $user->employee_id) : null;

        return [
            'date' => $today,
            'date_label' => CarbonImmutable::parse($today, $this->tz())->format('d/m/Y'),
            'name' => $user->name,
            'employee_id' => $user->employee_id,
            'checked_in' => $clockInPayload !== null,
            'can_clock_in' => $clockInPayload === null,
            'can_clock_out' => $clockInPayload !== null && $clockOutPayload === null,
            'clock_in' => $clockInPayload,
            'clock_out' => $clockOutPayload,
            'status' => $clockInPayload['status'] ?? null,
            'status_label' => $clockInPayload['status_label'] ?? null,
            'late_minutes' => $clockInPayload['late_minutes'] ?? 0,
        ];
    }

    public function history(Request $request): JsonResponse
    {
        $user = $request->user();
        $nowLocal = CarbonImmutable::now($this->tz());
        $today = $nowLocal->format('Y-m-d');
        [$from, $to] = $this->dayRange($today);

        $records = $this->allRecords($user);

        $quietToday = DB::table('quiet_check_ins')
            ->where('user_id', $user->id)
            ->where('created_at', '>=', $from)
            ->where('created_at', '<', $to)
            ->orderByDesc('id')
            ->first();

        return response()->json([
            'name' => $user->name,
            'employee_id' => $user->employee_id,
            'now' => $nowLocal->toIso8601String(),
            'settings' => $this->settings(),
            'today' => $this->todaySummary($user, $this->todayRows($user->id, $today), $today),
            'quiet_check_in_today' => $quietToday ? $this->quietPayload($quietToday, $user->name, $user->employee_id) : null,
            'records' => $records,
        ]);
    }

    public function clock(Request $request): JsonResponse
    {
        $data = $request->validate([
            'type' => 'required|in:in,out',
            'latitude' => 'nullable|numeric|between:-90,90',
            'longitude' => 'nullable|numeric|between:-180,180',
        ]);

        $user = $request->user();
        $nowUtc = CarbonImmutable::now('UTC');
        $today = $nowUtc->setTimezone($this->tz())->format('Y-m-d');
        [$from, $to] = $this->dayRange($today);

        $rows = DB::table('attendances')
            ->where('user_id', $user->id)
            ->where('created_at', '>=', $from)
            ->where('created_at', '<', $to)
            ->orderBy('id')
            ->get()
            ->all();

        $clockIn = null;
        $clockOut = null;
        foreach ($rows as $row) {
            if ($row->type === 'in' && $clockIn === null) {
                $clockIn = $row;
            }
            if ($row->type === 'out') {
                $clockOut = $row;
            }
        }

        if ($data['type'] === 'in') {
            if ($clockIn !== null) {
                $existing = $this->recordPayload($clockIn, $user->name, $user->employee_id);

                return response()->json([
                    'message' => "Kamu sudah Check In hari ini pukul {$existing['time_wib']} WIB ({$existing['status_label']}). Tidak perlu check in ulang.",
                    'already_checked_in' => true,
                    'record' => $existing,
                ], 422);
            }

            $status = $this->statusFor($nowUtc, $today);
            $id = DB::table('attendances')->insertGetId([
                'user_id' => $user->id,
                'type' => 'in',
                'latitude' => $data['latitude'] ?? null,
                'longitude' => $data['longitude'] ?? null,
                'status' => $status['status'],
                'created_at' => $nowUtc->format('Y-m-d H:i:s'),
            ]);
            $record = $this->recordPayload(DB::table('attendances')->where('id', $id)->first(), $user->name, $user->employee_id);
            $suffix = $record['late_minutes'] > 0 ? " {$record['late_minutes']} menit" : '';

            return response()->json([
                'message' => "Clock In tersimpan pukul {$record['time_wib']} WIB - {$record['status_label']}{$suffix}.",
                'record' => $record,
            ], 201);
        }

        if ($clockIn === null) {
            return response()->json(['message' => 'Kamu belum Clock In hari ini.'], 422);
        }
        if ($clockOut !== null) {
            $existingOut = $this->recordPayload($clockOut, $user->name, $user->employee_id);

            return response()->json([
                'message' => "Kamu sudah Clock Out hari ini pukul {$existingOut['time_wib']} WIB.",
                'already_clocked_out' => true,
                'record' => $existingOut,
            ], 422);
        }

        $id = DB::table('attendances')->insertGetId([
            'user_id' => $user->id,
            'type' => 'out',
            'latitude' => $data['latitude'] ?? null,
            'longitude' => $data['longitude'] ?? null,
            'status' => null,
            'created_at' => $nowUtc->format('Y-m-d H:i:s'),
        ]);
        $record = $this->recordPayload(DB::table('attendances')->where('id', $id)->first(), $user->name, $user->employee_id);

        return response()->json([
            'message' => "Clock Out tersimpan pukul {$record['time_wib']} WIB.",
            'record' => $record,
        ], 201);
    }

    public function lateReason(Request $request): JsonResponse
    {
        $data = $request->validate([
            'category' => 'required|in:macet,pribadi,keluarga,kesehatan,lainnya',
            'note' => 'required|string|max:500',
            'incident_time' => 'required|date_format:H:i',
            'proof' => 'required|file|mimes:jpg,jpeg,png,webp,pdf|max:2048',
        ], [
            'note.required' => 'Keterangan wajib diisi.',
            'proof.required' => 'Bukti wajib dilampirkan.',
            'proof.uploaded' => 'Bukti gagal diunggah. Ukuran maksimal 2 MB.',
            'proof.mimes' => 'Bukti harus berupa foto atau PDF.',
            'proof.max' => 'Ukuran bukti maksimal 2 MB.',
        ]);

        $user = $request->user();
        $today = CarbonImmutable::now($this->tz())->format('Y-m-d');
        $clockIn = null;
        foreach ($this->todayRows($user->id, $today) as $row) {
            if ($row->type === 'in') {
                $clockIn = $row;
                break;
            }
        }

        if ($clockIn === null) {
            return response()->json(['message' => 'Kamu belum Clock In hari ini.'], 422);
        }
        if ($this->statusFor(CarbonImmutable::parse((string) $clockIn->created_at, 'UTC'), $today)['status'] !== 'late') {
            return response()->json(['message' => 'Kamu tidak terlambat hari ini.'], 422);
        }
        if ($this->lateReasonFor((int) $clockIn->id) !== null) {
            return response()->json(['message' => 'Alasan terlambat hari ini sudah dikirim.'], 422);
        }

        $path = $request->file('proof')->store('late-proofs', 'local');
        abort_if($path === false, 500, 'Bukti gagal disimpan.');

        $now = CarbonImmutable::now('UTC')->format('Y-m-d H:i:s');
        DB::table('late_reasons')->insert([
            'user_id' => $user->id,
            'attendance_id' => $clockIn->id,
            'category' => $data['category'],
            'note' => $data['note'],
            'incident_time' => $data['incident_time'],
            'proof_path' => $path,
            'created_at' => $now,
            'updated_at' => $now,
        ]);

        return response()->json(['message' => 'Alasan terlambat tersimpan.'], 201);
    }

    public function quietCheckIn(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => 'nullable|string|max:50',
            'to_employee_id' => 'nullable|string|max:50',
            'mood' => 'nullable|string|max:30',
            'message' => 'nullable|string|max:500',
            'latitude' => 'nullable|numeric|between:-90,90',
            'longitude' => 'nullable|numeric|between:-180,180',
        ]);

        $user = $request->user();
        $nowUtc = CarbonImmutable::now('UTC');
        $today = $nowUtc->setTimezone($this->tz())->format('Y-m-d');
        [$from, $to] = $this->dayRange($today);

        $existingQuiet = DB::table('quiet_check_ins')
            ->where('user_id', $user->id)
            ->where('created_at', '>=', $from)
            ->where('created_at', '<', $to)
            ->orderBy('id')
            ->first();

        if ($existingQuiet !== null) {
            $existing = $this->quietPayload($existingQuiet, $user->name, $user->employee_id);

            return response()->json([
                'success' => false,
                'already_checked_in' => true,
                'message' => "Quiet Check-In hari ini sudah dikirim pukul {$existing['time_wib']} WIB. Tidak perlu kirim ulang.",
                'record' => $existing,
                'quiet_check_in' => $existing,
            ], 422);
        }

        $quietId = DB::table('quiet_check_ins')->insertGetId([
            'user_id' => $user->id,
            'employee_id' => $user->employee_id,
            'to_employee_id' => $data['to_employee_id'] ?? null,
            'mood' => $data['mood'] ?? 'neutral',
            'message' => $data['message'] ?? null,
            'latitude' => $data['latitude'] ?? null,
            'longitude' => $data['longitude'] ?? null,
            'created_at' => $nowUtc->format('Y-m-d H:i:s'),
            'updated_at' => $nowUtc->format('Y-m-d H:i:s'),
        ]);

        $quiet = $this->quietPayload(DB::table('quiet_check_ins')->where('id', $quietId)->first(), $user->name, $user->employee_id);
        $suffix = $quiet['late_minutes'] > 0 ? " {$quiet['late_minutes']} menit" : '';

        return response()->json([
            'success' => true,
            'message' => "Quiet Check-In terkirim pukul {$quiet['time_wib']} WIB - {$quiet['status_label']}{$suffix}.",
            'record' => $quiet,
            'quiet_check_in' => $quiet,
        ], 201);
    }

    public function quietHistory(Request $request): JsonResponse
    {
        $user = $request->user();
        $nowLocal = CarbonImmutable::now($this->tz());
        $today = $nowLocal->format('Y-m-d');
        [$from, $to] = $this->dayRange($today);

        $records = DB::table('attendances')
            ->where('user_id', $user->id)
            ->where('type', 'in')
            ->orderByDesc('id')
            ->limit(30)
            ->get()
            ->map(fn ($row) => $this->recordPayload($row, $user->name, $user->employee_id))
            ->values();

        $quietRecords = DB::table('quiet_check_ins')
            ->where('user_id', $user->id)
            ->orderByDesc('id')
            ->limit(30)
            ->get()
            ->map(fn ($row) => $this->quietPayload($row, $user->name, $user->employee_id))
            ->values();

        $quietToday = DB::table('quiet_check_ins')
            ->where('user_id', $user->id)
            ->where('created_at', '>=', $from)
            ->where('created_at', '<', $to)
            ->orderByDesc('id')
            ->first();

        return response()->json([
            'name' => $user->name,
            'employee_id' => $user->employee_id,
            'now' => $nowLocal->toIso8601String(),
            'settings' => $this->settings(),
            'today' => $this->todaySummary($user, $this->todayRows($user->id, $today), $today),
            'quiet_check_in_today' => $quietToday ? $this->quietPayload($quietToday, $user->name, $user->employee_id) : null,
            'records' => $records,
            'quiet_records' => $quietRecords,
        ]);
    }
}
