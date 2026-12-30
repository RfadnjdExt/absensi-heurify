<?php

return [
    // Jam masuk kantor (WIB) dan toleransi keterlambatan (menit).
    'work_start' => env('ATTENDANCE_WORK_START', '08:00'),
    'tolerance_minutes' => (int) env('ATTENDANCE_TOLERANCE_MINUTES', 10),
    'timezone' => env('ATTENDANCE_TIMEZONE', 'Asia/Jakarta'),
];
