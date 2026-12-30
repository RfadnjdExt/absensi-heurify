package com.heurify.absensi.modules

import android.content.Context
import android.telephony.TelephonyManager
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.EventChannel.EventSink

object DeadZoneProfile {
    fun checkSignalStatus(context: Context, result: Result) {
        val telephonyManager = context.getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
        val networkType = telephonyManager.networkType
        val isDeadZone = networkType == TelephonyManager.NETWORK_TYPE_UNKNOWN

        result.success(mapOf(
            "is_dead_zone" to isDeadZone,
            "network_type" to networkType,
            "signal_strength" to if (isDeadZone) 0 else 1,
            "recommended_mode" to if (isDeadZone) "offline_queue" else "online_sync",
        ))
    }

    fun startSignalStream(context: Context, sink: EventSink) {
        sink.success("signal_status_ready")
    }
}