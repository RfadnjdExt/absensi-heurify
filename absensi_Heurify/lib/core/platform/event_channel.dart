import 'package:flutter/services.dart';

class EventChannelBridge {
  static const _eventChannel = EventChannel('com.heurify.absensi/events');

  static final Stream<dynamic> motionSensorStream =
      _eventChannel.receiveBroadcastStream('motion_sensor');

  static final Stream<dynamic> batteryThermalStream =
      _eventChannel.receiveBroadcastStream('battery_thermal');

  static final Stream<dynamic> geofenceStream =
      _eventChannel.receiveBroadcastStream('geofence_event');

  static final Stream<dynamic> syncProgressStream =
      _eventChannel.receiveBroadcastStream('sync_progress');

  static final Stream<dynamic> signalStatusStream =
      _eventChannel.receiveBroadcastStream('signal_status');
}
