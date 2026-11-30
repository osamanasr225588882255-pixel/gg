import 'package:flutter_test/flutter_test.dart';
import 'package:hijri_calendar_pro/core/hijri_date.dart';

void main() {
  group('HijriDate civil conversion', () {
    test('converts an epoch date and round-trips common dates', () {
      final dates = [DateTime(2024, 3, 11), DateTime(2025, 1, 1), DateTime(2000, 1, 1), DateTime(2035, 12, 31)];
      for (final date in dates) {
        final hijri = HijriDate.fromGregorian(date);
        final roundTrip = hijri.toGregorian();
        expect(roundTrip.year, date.year);
        expect(roundTrip.month, date.month);
        expect(roundTrip.day, date.day);
      }
    });
    test('supports 29 and 30 day months and month navigation', () {
      for (var year = 1400; year < 1500; year++) {
        for (var month = 1; month <= 12; month++) {
          expect([29, 30], contains(HijriDate.monthLength(year, month)));
        }
      }
      expect(HijriDate(1445, 12, 30).addMonths(1), const HijriDate(1446, 1, 29));
    });
  });
}
