<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        foreach (['phone' => 20, 'address' => 255, 'photo_path' => 255] as $column => $length) {
            if (! Schema::hasColumn('users', $column)) {
                Schema::table('users', fn (Blueprint $table) => $table->string($column, $length)->nullable());
            }
        }
    }

    // Tidak menghapus kolom: sebagian bisa sudah ada sebelum migrasi ini.
    public function down(): void
    {
    }
};
