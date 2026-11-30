/// التحويل الحسابي المدني (التقويم الجدولي)، وليس تقويم أم القرى.
class HijriDate {
  final int year;
  final int month;
  final int day;
  const HijriDate(this.year, this.month, this.day);

  static const monthNames = <String>[
    'محرم', 'صفر', 'ربيع الأول', 'ربيع الآخر', 'جمادى الأولى', 'جمادى الآخرة',
    'رجب', 'شعبان', 'رمضان', 'شوال', 'ذو القعدة', 'ذو الحجة',
  ];
  String get monthName => monthNames[month - 1];
  String get formatted => '$day $monthName $year هـ';

  static int _gregorianJdn(DateTime d) {
    final a = (14 - d.month) ~/ 12;
    final y = d.year + 4800 - a;
    final m = d.month + 12 * a - 3;
    return d.day + (153 * m + 2) ~/ 5 + 365 * y + y ~/ 4 - y ~/ 100 + y ~/ 400 - 32045;
  }

  static int _islamicJdn(int year, int month, int day) =>
      day + ((59 * (month - 1) + 1) ~/ 2) + (year - 1) * 354 + (3 + 11 * year) ~/ 30 + 1948440;

  static HijriDate fromGregorian(DateTime date) {
    final jd = _gregorianJdn(DateTime.utc(date.year, date.month, date.day));
    final year = ((30 * (jd - 1948440) + 10646) ~/ 10631);
    var month = ((jd - _islamicJdn(year, 1, 1)) * 2 / 59).ceil() + 1;
    if (month < 1) month = 1;
    if (month > 12) month = 12;
    final day = jd - _islamicJdn(year, month, 1) + 1;
    return HijriDate(year, month, day);
  }

  DateTime toGregorian() {
    final jd = _islamicJdn(year, month, day);
    // Integer Julian day number to Gregorian calendar date.
    final a = jd + 32044;
    final b = (4 * a + 3) ~/ 146097;
    final c = a - (146097 * b) ~/ 4;
    final d = (4 * c + 3) ~/ 1461;
    final e = c - (1461 * d) ~/ 4;
    final m = (5 * e + 2) ~/ 153;
    final day = e - (153 * m + 2) ~/ 5 + 1;
    final month = m + 3 - 12 * (m ~/ 10);
    final year = 100 * b + d - 4800 + m ~/ 10;
    return DateTime(year, month, day);
  }

  static int monthLength(int year, int month) => _islamicJdn(year, month == 12 ? 1 : month + 1, 1) -
      _islamicJdn(month == 12 ? year + 1 : year, month == 12 ? 1 : month + 1, 1);

  HijriDate addMonths(int amount) {
    final absolute = year * 12 + month - 1 + amount;
    final newYear = absolute ~/ 12;
    final newMonth = absolute % 12 + 1;
    return HijriDate(newYear, newMonth, day.clamp(1, monthLength(newYear, newMonth)));
  }
}
