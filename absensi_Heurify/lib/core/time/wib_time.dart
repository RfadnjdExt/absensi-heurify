class WibTime {
  const WibTime._();

  static DateTime of(final DateTime t) => t.toUtc().add(const Duration(hours: 7));

  static String two(final int n) => n.toString().padLeft(2, '0');

  static String hm(final DateTime t) {
    final w = of(t);
    return '${two(w.hour)}:${two(w.minute)}';
  }

  static String date(final DateTime t) {
    final w = of(t);
    return '${two(w.day)}/${two(w.month)}/${w.year}';
  }

  static String dateTime(final DateTime t) => '${date(t)} ${hm(t)}';
}
