<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class LateReasonTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        Storage::fake('local');
        Sanctum::actingAs(User::create([
            'employee_id' => 'T001', 'name' => 'Uji', 'email' => 'uji@example.test',
            'role' => 'employee', 'password' => 'rahasia',
        ]));
    }

    private function clockInAt(string $wib): void
    {
        Carbon::setTestNow(Carbon::parse($wib, 'Asia/Jakarta'));
        \Carbon\CarbonImmutable::setTestNow(Carbon::getTestNow()->toImmutable());
        $this->postJson('/api/attendance/clock', ['type' => 'in'])->assertCreated();
    }

    private function form(array $override = []): array
    {
        return array_merge([
            'category' => 'macet',
            'note' => 'Macet di jalan',
            'incident_time' => '07:45',
            'proof' => UploadedFile::fake()->create('bukti.jpg', 300, 'image/jpeg'),
        ], $override);
    }

    private function send(array $data)
    {
        return $this->post('/api/attendance/late-reason', $data, ['Accept' => 'application/json']);
    }

    public function test_late_employee_can_submit_once(): void
    {
        $this->clockInAt('2026-12-30 08:25');
        $this->send($this->form())->assertCreated();

        $path = DB::table('late_reasons')->value('proof_path');
        Storage::disk('local')->assertExists($path);

        $this->getJson('/api/attendance/history')
            ->assertJsonPath('today.clock_in.late_reason.category', 'macet')
            ->assertJsonPath('records.0.late_reason.incident_time', '07:45')
            ->assertJsonMissingPath('today.clock_in.late_reason.proof_path');

        $this->send($this->form())->assertStatus(422);
        $this->assertSame(1, DB::table('late_reasons')->count());
    }

    public function test_on_time_employee_is_rejected(): void
    {
        $this->clockInAt('2026-12-30 08:10');
        $this->send($this->form())->assertStatus(422);
        $this->assertSame(0, DB::table('late_reasons')->count());
    }

    public function test_rejected_without_clock_in(): void
    {
        $this->send($this->form())->assertStatus(422);
    }

    public function test_proof_is_required_and_checked(): void
    {
        $this->clockInAt('2026-12-30 09:00');
        $this->send($this->form(['proof' => null]))->assertJsonValidationErrors('proof');
        $this->send($this->form(['proof' => UploadedFile::fake()->create('x.exe', 10)]))->assertJsonValidationErrors('proof');
        $this->send($this->form(['proof' => UploadedFile::fake()->create('besar.jpg', 3000, 'image/jpeg')]))->assertJsonValidationErrors('proof');
    }
}
