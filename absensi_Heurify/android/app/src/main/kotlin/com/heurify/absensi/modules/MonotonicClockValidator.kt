package com.heurify.absensi.modules

import android.content.Context
import android.os.SystemClock

object MonotonicClockValidator {
    private val monotonicStart = SystemClock.elapsedRealtime()

    fun getMonotonicTimestampMs(): Long {
        return SystemClock.elapsedRealtime()
    }

    fun getElapsedSinceStartMs(): Long {
        return SystemClock.elapsedRealtime() - monotonicStart
    }

    fun validateMomentIntegrity(clientTimestampMs: Long, toleranceMs: Long = 5000): Boolean {
        val monotonicNow = getMonotonicTimestampMs()
        val wallClockNow = System.currentTimeMillis()
        val drift = kotlin.math.abs(wallClockNow - clientTimestampMs)
        return drift <= toleranceMs
    }
}