package com.heurify.absensi.modules

import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import io.flutter.plugin.common.EventChannel.EventSink

class MotionSensorModule : SensorEventListener {
    private lateinit var sensorManager: SensorManager
    private var accelerometer: Sensor? = null
    private var eventSink: EventSink? = null
    private var isStationary = true
    private var lastUpdate = 0L

    fun startMotionStream(context: Context, sink: EventSink) {
        sensorManager = context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
        accelerometer = sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
        eventSink = sink
        lastUpdate = System.currentTimeMillis()
        if (accelerometer != null) {
            sensorManager.registerListener(this, accelerometer!!, SensorManager.SENSOR_DELAY_NORMAL)
        }
        sink.success("motion_sensor_ready")
    }

    override fun onSensorChanged(event: SensorEvent?) {
        if (event == null || eventSink == null) return
        val currentTime = System.currentTimeMillis()
        if (currentTime - lastUpdate > 500) {
            lastUpdate = currentTime
            val x = event.values[0]
            val y = event.values[1]
            val z = event.values[2]
            val acceleration = kotlin.math.sqrt(x * x + y * y + z * z)
            val isMoving = acceleration > 12.0 // threshold ~ 12 m/s^2

            if (isMoving == isStationary) {
                isStationary = !isMoving
                eventSink!!.success(mapOf(
                    "type" to "motion_state_change",
                    "is_moving" to isMoving,
                    "acceleration" to acceleration,
                    "timestamp_ms" to currentTime,
                ))
            }
        }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    fun stop() {
        if (::sensorManager.isInitialized) sensorManager.unregisterListener(this); eventSink = null
    }
}