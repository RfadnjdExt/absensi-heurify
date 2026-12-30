<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->string('phone', 20)->nullable();
        });

        Schema::create('time_off_requests', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->string('phone', 20);
            $table->string('email');
            $table->date('start_date');
            $table->date('end_date');
            $table->unsignedTinyInteger('days');
            $table->string('reason', 500);
            $table->string('letter_path');
            $table->string('status', 10)->default('pending');
            $table->unsignedBigInteger('decided_by')->nullable();
            $table->timestamps();
        });

        Schema::create('shift_change_requests', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->foreignId('target_user_id')->constrained('users')->cascadeOnDelete();
            $table->string('phone', 20);
            $table->string('email');
            $table->string('target_phone', 20);
            $table->string('target_email');
            $table->date('shift_date');
            $table->string('reason', 500);
            $table->string('status', 10)->default('pending');
            $table->unsignedBigInteger('decided_by')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('shift_change_requests');
        Schema::dropIfExists('time_off_requests');
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('phone');
        });
    }
};
