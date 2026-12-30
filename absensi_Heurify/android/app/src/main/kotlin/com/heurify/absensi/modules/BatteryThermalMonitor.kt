package com.heurify.absensi.modules

import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.EventChannel.EventSink

object BatteryThermalMonitor {
    fun getBatteryThermalStatus(context: Context, result: Result) {
        val filter = IntentFilter(Intent.ACTION_BATTERY_CHANGED)
        val intent = context.registerReceiver(null, filter)

        val level = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        val percent = if (scale > 0) (level * 100 / scale) else -1
        val temp = (intent?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, 0) ?: 0) / 10.0
        val isLowBattery = percent < 20
        val isThermalHigh = temp > 40.0

        result.success(mapOf(
            "battery_percent" to percent,
            "temperature_celsius" to temp,
            "is_low_battery" to isLowBattery,
            "is_thermal_high" to isThermalHigh,
            "power_save_recommended" to (isLowBattery || isThermalHigh),
        ))
    }

    fun startBatteryThermalStream(context: Context, sink: EventSink) {
        sink.success("battery_thermal_ready")
    }
}