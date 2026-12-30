<?php

namespace Tests\Feature;

use App\Models\User;
use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Storage;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class RequestFlowTest extends TestCase
{
    use RefreshDatabase;

    private User $a;
    private User $b;
    private User $boss;
    private User $chief;

    protected function setUp(): void
    {
        parent::setUp();
        Storage::fake('local');
        Carbon::setTestNow('2026-03-10 02:00:00');
        CarbonImmutable::setTestNow('2026-03-10 02:00:00');
        [$this->a, $this->b, $this->boss, $this->chief] = array_map(fn ($id) => User::create([
            'employee_id' => $id, 'name' => "Nama $id", 'email' => strtolower($id).'@example.test',
            'role' => 'employee', 'password' => 'rahasia',
        ]), ['A1', 'B1', 'ADM', 'ATS']);
        $this->boss->forceFill(['role' => 'admin'])->save();
        $this->chief->forceFill(['role' => 'atasan'])->save();
    }

    private function leave(array $o = [])
    {
        return $this->post('/api/time-off', $o + [
            'phone' => '081234567890', 'email' => 'a1@example.test', 'start_date' => '2026-03-20',
            'days' => 3, 'reason' => 'Acara keluarga',
            'letter' => UploadedFile::fake()->create('surat.pdf', 100, 'application/pdf'),
        ], ['Accept' => 'application/json']);
    }

    public function test_leave_is_forwarded_by_admin_and_decided_by_atasan(): void
    {
        Sanctum::actingAs($this->a);
        $this->leave()->assertCreated();
        $this->getJson('/api/time-off')->assertJsonPath('used', 0)->assertJsonPath('items.0.status', 'pending');
        $this->leave()->assertStatus(422);
        $this->leave(['start_date' => '2026-04-01', 'days' => 10])->assertStatus(422);
        $this->getJson('/api/admin/requests')->assertForbidden();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'approved'])->assertForbidden();
        $this->getJson('/api/admin/time-off/1/file')->assertForbidden();

        Sanctum::actingAs($this->chief);
        $this->getJson('/api/admin/requests')->assertOk()->assertJsonCount(0, 'time_off');
        $this->get('/api/admin/time-off/1/file')->assertForbidden();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'approved'])->assertStatus(422);

        Sanctum::actingAs($this->boss);
        $this->getJson('/api/admin/requests')->assertOk()->assertJsonPath('time_off.0.employee_id', 'A1');
        $this->get('/api/admin/time-off/1/file')->assertOk();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'approved'])->assertForbidden();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'forwarded'])->assertOk();

        Sanctum::actingAs($this->chief);
        $this->getJson('/api/admin/requests')->assertJsonCount(1, 'time_off')->assertJsonCount(0, 'late_reasons');
        $this->get('/api/admin/time-off/1/file')->assertOk();
        $this->get('/api/admin/late-reasons/1/file')->assertForbidden();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'forwarded'])->assertForbidden();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'approved'])->assertOk();
        $this->postJson('/api/admin/time-off/1/decision', ['status' => 'rejected'])->assertStatus(422);

        Sanctum::actingAs($this->a);
        $this->getJson('/api/time-off')->assertJsonPath('used', 3);
    }

    public function test_shift_change(): void
    {
        Sanctum::actingAs($this->a);
        $form = ['phone' => '081234567890', 'email' => 'a1@example.test', 'target_user_id' => $this->b->id,
            'target_phone' => '081298765432', 'target_email' => 'b1@example.test',
            'shift_date' => '2026-03-12', 'reason' => 'Ada urusan'];
        $this->getJson('/api/employees')->assertJsonCount(3, 'employees');
        $this->postJson('/api/shift-changes', $form)->assertCreated();
        $this->postJson('/api/shift-changes', ['target_user_id' => $this->a->id] + $form)->assertStatus(422);
        $this->getJson('/api/shift-changes')->assertJsonPath('items.0.target_employee_id', 'B1');
    }

    public function test_history_visibility(): void
    {
        Sanctum::actingAs($this->b);
        $this->postJson('/api/attendance/clock', ['type' => 'in', 'latitude' => -6.2, 'longitude' => 106.8])
            ->assertCreated()->assertJsonPath('record.latitude', null);
        $this->postJson('/api/quiet-check-in', ['latitude' => -6.2, 'longitude' => 106.8])->assertCreated();

        Sanctum::actingAs($this->a);
        $rows = $this->getJson('/api/attendance/history')->assertOk()->json('records');
        $this->assertCount(2, $rows);
        foreach ($rows as $row) {
            $this->assertSame('B1', $row['employee_id']);
            $this->assertNull($row['latitude']);
            $this->assertNull($row['status']);
        }
        $this->getJson('/api/attendance/history')->assertJsonPath('today.checked_in', false);

        Sanctum::actingAs($this->boss);
        $this->getJson('/api/attendance/history')
            ->assertJsonPath('records.0.latitude', -6.2)
            ->assertJsonPath('records.0.status', 'late');
    }
}
