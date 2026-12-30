package com.heurify.absensi.modules

import android.content.Context
import io.flutter.plugin.common.EventChannel.EventSink

object BackgroundSyncManager {
    fun triggerBackgroundSync(context: Context) {
        // WorkManager akan diinisialisasi di sini untuk sinkronisasi latar belakang
    }

    fun startSyncStream(context: Context, sink: EventSink) {
        sink.success("sync_ready")
    }
}