import 'package:intl/intl.dart';

class TimeGreeting {
  static ({String code, String text, String image}) getGreeting(final DateTime now) {
    final hour = now.hour;

    if (hour >= 4 && hour < 11) {
      return (
        code: 'GOOD_MORNING',
        text: 'GOOD MORNING',
        image: 'morning',
      );
    } else if (hour >= 11 && hour < 15) {
      return (
        code: 'GOOD_AFTERNOON',
        text: 'GOOD AFTERNOON',
        image: 'afternoon',
      );
    } else if (hour >= 15 && hour < 19) {
      return (
        code: 'GOOD_EVENING',
        text: 'GOOD EVENING',
        image: 'evening',
      );
    } else {
      return (
        code: 'GOOD_NIGHT',
        text: 'GOOD NIGHT',
        image: 'night',
      );
    }
  }

  static String formatTime(final DateTime now) {
    return DateFormat('HH:mm', 'id_ID').format(now);
  }

  static String formatDate(final DateTime now) {
    return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);
  }
}
