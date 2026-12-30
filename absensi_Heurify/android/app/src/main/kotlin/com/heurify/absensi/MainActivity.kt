package com.heurify.absensi

import android.content.Context
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.EventChannel
import com.heurify.absensi.modules.*

class MainActivity : FlutterFragmentActivity() {

    private lateinit var methodChannel: MethodChannel
    private lateinit var eventChannel: EventChannel

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.heurify.absensi/method")
        eventChannel = EventChannel(flutterEngine.dartExecutor.binaryMessenger, "com.heurify.absensi/events")

        // Method Channel handler
        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "validateMoment" -> {
                    val lat = call.argument<Double>("latitude") ?: 0.0
                    val lon = call.argument<Double>("longitude") ?: 0.0
                    val type = call.argument<String>("attendance_type") ?: "clock_in"
                    MomentTrustAttestation.validateMoment(this@MainActivity, lat, lon, type, result)
                }
                "startGeofenceMonitoring" -> {
                    val lat = call.argument<Double>("latitude") ?: 0.0
                    val lon = call.argument<Double>("longitude") ?: 0.0
                    val radius = call.argument<Double>("radius_meters") ?: 100.0
                    ZoneGeofenceModule.startGeofenceMonitoring(this@MainActivity, lat, lon, radius)
                    result.success(null)
                }
                "getBatteryThermalStatus" -> {
                    BatteryThermalMonitor.getBatteryThermalStatus(this@MainActivity, result)
                }
                "saveEncryptedQueueEntry" -> {
                    val entry = call.arguments as? Map<*,*> ?: emptyMap<Any?, Any?>()
                    EncryptedQueueStore.saveEncryptedQueueEntry(this@MainActivity, entry)
                    result.success(null)
                }
                "triggerBackgroundSync" -> {
                    BackgroundSyncManager.triggerBackgroundSync(this@MainActivity)
                    result.success(null)
                }
                "checkSignalStatus" -> {
                    DeadZoneProfile.checkSignalStatus(this@MainActivity, result)
                }
                else -> result.notImplemented()
            }
        }

        // Event Channel handlers - stream subscription
        eventChannel.setStreamHandler(
            object : EventChannel.StreamHandler {
                private var motionSubscription: MotionSensorModule? = null
                private var batterySubscription: BatteryThermalMonitor? = null
                private var geofenceSubscription: ZoneGeofenceModule? = null
                private var syncSubscription: BackgroundSyncManager? = null
                private var signalSubscription: DeadZoneProfile? = null

                override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                    motionSubscription = MotionSensorModule().also { it.startMotionStream(this@MainActivity, events) }
                    BatteryThermalMonitor.startBatteryThermalStream(this@MainActivity, events)
                    ZoneGeofenceModule.startGeofenceStream(this@MainActivity, events)
                    BackgroundSyncManager.startSyncStream(this@MainActivity, events)
                    DeadZoneProfile.startSignalStream(this@MainActivity, events)
                }

                override fun onCancel(arguments: Any?) {
                    motionSubscription?.stop()
                }
            }
        )
    }
}