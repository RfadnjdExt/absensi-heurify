<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Schema;

class DemoUserSeeder extends Seeder
{
    public function run(): void
    {
        $accounts = [
            ['EMP002', 'Budi Santoso 2', 'budi2@heurify.test'],
            ['EMP003', 'Budi Santoso', 'budi3@heurify.test'],
        ];

        foreach ($accounts as [$employeeId, $name, $email]) {
            $user = User::where('email', $email)->first()
                ?? User::where('employee_id', $employeeId)->first()
                ?? new User();

            $data = [
                'employee_id' => $user->employee_id ?: $employeeId,
                'name' => $user->name ?: $name,
                'email' => $email,
                'password' => 'Demo12345',
            ];
            if (Schema::hasColumn('users', 'role')) {
                $data['role'] = $user->role ?: 'employee';
            }

            $user->forceFill($data)->save();
        }
    }
}