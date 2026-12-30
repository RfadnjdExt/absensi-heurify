class ApiConstants {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  static const String loginEndpoint = '/auth/login';
  static const String biometricEndpoint = '/auth/biometric';
  static const String attendanceEndpoint = '/attendance';
  static const String midDayPivotEndpoint = '/attendance/mid-day-pivot';
  static const String teamHubEndpoint = '/team-hub';
  static const String overlapRadarEndpoint = '/team-hub/overlap-radar';
  static const String buddyCheckInEndpoint = '/buddy-checkin';
  static const String shiftSwapEndpoint = '/schedule/shift-swap';
  static const String overtimeBalanceEndpoint = '/schedule/overtime-balance';
  static const String rhythmStoryEndpoint = '/rhythm/story';
  static const String quietCheckInEndpoint = '/rhythm/quiet-checkin';
  static const String offDutyEndpoint = '/rhythm/off-duty';
  static const String reconcileEndpoint = '/sync/reconcile';

  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
