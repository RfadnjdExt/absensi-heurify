<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class ProfileTest extends TestCase
{
    use RefreshDatabase;

    public function test_register_saves_address_and_profile_can_be_updated(): void
    {
        Storage::fake('local');
        $this->postJson('/api/auth/register', [
            'employee_id' => 'KRY001', 'name' => 'Tes', 'email' => 'tes@example.com',
            'password' => '1234', 'address' => 'Bekasi',
        ])->assertCreated();

        Sanctum::actingAs(User::where('employee_id', 'KRY001')->first());
        $this->getJson('/api/profile')->assertOk()->assertJsonPath('address', 'Bekasi');

        $this->post('/api/profile', [
            'phone' => '081234567890', 'address' => 'Tarumajaya',
            'photo' => UploadedFile::fake()->createWithContent('foto.png', base64_decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==')),
        ], ['Accept' => 'application/json'])
            ->assertOk()->assertJsonPath('phone', '081234567890');
    }
}
