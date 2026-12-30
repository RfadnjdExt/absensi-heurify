<?php

namespace App\Console\Commands;

use App\Models\User;
use Illuminate\Console\Command;

class SetAdmin extends Command
{
    protected $signature = 'admin:set {employee_id} {--atasan : jadikan atasan} {--remove : kembalikan jadi karyawan}';

    protected $description = 'Atur peran akun: admin, atasan, atau karyawan';

    public function handle(): int
    {
        $user = User::where('employee_id', $this->argument('employee_id'))->first();
        if (! $user) {
            $this->error('ID karyawan tidak ditemukan. Daftarkan dulu lewat aplikasi.');

            return self::FAILURE;
        }
        $user->forceFill(['role' => $this->option('remove') ? 'employee' : ($this->option('atasan') ? 'atasan' : 'admin')])->save();
        $this->info("{$user->name} sekarang: {$user->role}");

        return self::SUCCESS;
    }
}
