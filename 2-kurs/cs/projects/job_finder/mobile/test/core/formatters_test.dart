import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/utils/formatters.dart';

void main() {
  group('salary', () {
    test('range', () => expect(Formatters.salary(1200, 1800), r'$1,200 – $1,800'));
    test('only min', () => expect(Formatters.salary(500, null), r'$500 dan'));
    test('only max', () => expect(Formatters.salary(null, 900), r'$900 gacha'));
    test('none', () => expect(Formatters.salary(null, null), 'Kelishiladi'));
  });

  group('timeAgo', () {
    final now = DateTime(2026, 11, 21, 12);
    test('null', () => expect(Formatters.timeAgo(null, now: now), ''));
    test('now', () => expect(Formatters.timeAgo(now, now: now), 'hozir'));
    test('minutes', () => expect(Formatters.timeAgo(now.subtract(const Duration(minutes: 5)), now: now), '5 daq oldin'));
    test('hours', () => expect(Formatters.timeAgo(now.subtract(const Duration(hours: 2)), now: now), '2 soat oldin'));
    test('days', () => expect(Formatters.timeAgo(now.subtract(const Duration(days: 3)), now: now), '3 kun oldin'));
    test('old date', () => expect(Formatters.timeAgo(DateTime(2026, 1, 5), now: now), '05.01.2026'));
  });
}
