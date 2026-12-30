package com.heurify.absensi.modules

import android.content.Context
import io.flutter.plugin.common.MethodChannel.Result

object MomentTrustAttestation {
    private val validator = MonotonicClockValidator

    fun validateMoment(
        context: Context,
        latitude: Double,
        longitude: Double,
        attendanceType: String,
        result: Result
    ) {
        val wallTimeMs = System.currentTimeMillis()
        val monotonicMs = validator.getMonotonicTimestampMs()
        val isIntegrityValid = validator.validateMomentIntegrity(wallTimeMs)

        val trustToken = generateEphemeralToken(latitude, longitude, attendanceType, wallTimeMs)

        val response = mapOf(
            "status" to if (isIntegrityValid) "verified" else "pending",
            "timestamp_ms" to wallTimeMs,
            "monotonic_ms" to monotonicMs,
            "integrity_valid" to isIntegrityValid,
            "trust_token" to trustToken,
            "attendance_type" to attendanceType,
            "ephemeral" to true,
        )

        result.success(response)
    }

    private fun generateEphemeralToken(lat: Double, lon: Double, type: String, ts: Long): String {
        val source = "$lat:$lon:$type:$ts:${System.nanoTime()}"
        return source.hashCode().toString().plus("_").plus(ts.toString())
    }
}