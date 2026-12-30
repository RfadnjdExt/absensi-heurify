<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'employee_id' => 'EMP001',
            'name' => 'Naysha Syifa',
            'email' => 'naysha@heurify.com',
            'role' => 'employee',
            'is_biometric_enabled' => false,
            'password' => Hash::make('password'),
        ]);
    }
}
