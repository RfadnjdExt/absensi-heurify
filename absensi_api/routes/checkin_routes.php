<?php

use App\Http\Controllers\Api\CheckInController;
use App\Http\Controllers\Api\ProfileController;
use App\Http\Controllers\Api\RequestController;
use Illuminate\Support\Facades\Route;

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/attendance/history', [CheckInController::class, 'history']);
    Route::post('/attendance/clock', [CheckInController::class, 'clock']);
    Route::post('/attendance/late-reason', [CheckInController::class, 'lateReason'])->middleware('throttle:10,1');
    Route::post('/auth/logout', function (\Illuminate\Http\Request $request) {
        $token = $request->user()->currentAccessToken();
        if ($token instanceof \Laravel\Sanctum\PersonalAccessToken) {
            $token->delete();
        }

        return response()->json(['message' => 'Berhasil keluar.']);
    });
    Route::get('/profile', [ProfileController::class, 'show']);
    Route::post('/profile', [ProfileController::class, 'update'])->middleware('throttle:10,1');
    Route::get('/employees', [RequestController::class, 'employees']);
    Route::get('/time-off', [RequestController::class, 'timeOffIndex']);
    Route::post('/time-off', [RequestController::class, 'timeOffStore'])->middleware('throttle:10,1');
    Route::get('/shift-changes', [RequestController::class, 'shiftIndex']);
    Route::post('/shift-changes', [RequestController::class, 'shiftStore'])->middleware('throttle:10,1');
    Route::get('/admin/requests', [RequestController::class, 'adminIndex']);
    Route::post('/admin/{kind}/{id}/decision', [RequestController::class, 'decide'])
        ->whereIn('kind', ['time-off', 'shift-changes'])->whereNumber('id');
    Route::get('/admin/{kind}/{id}/file', [RequestController::class, 'file'])
        ->whereIn('kind', ['time-off', 'late-reasons'])->whereNumber('id');
    Route::get('/quiet-check-in/history', [CheckInController::class, 'quietHistory']);
    Route::post('/buddy-checkin', [CheckInController::class, 'quietCheckIn']);
    Route::post('/rhythm/quiet-checkin', [CheckInController::class, 'quietCheckIn']);
    Route::post('/quiet-check-in', [CheckInController::class, 'quietCheckIn']);
});
