import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:task_manager/core/utils/date_formatters.dart';

void main() {
  setUpAll(() async {
    Intl.defaultLocale = 'en_US';
    await initializeDateFormatting('en_US');
  });

  final now = DateTime(2026, 8, 20, 15, 30);

  test('createdSectionLabel covers relative and absolute days', () {
    expect(
      DateFormatters.createdSectionLabel(DateTime(2026, 8, 20, 9), now: now),
      'Today',
    );
    expect(
      DateFormatters.createdSectionLabel(DateTime(2026, 8, 19, 22), now: now),
      'Yesterday',
    );
    expect(
      DateFormatters.createdSectionLabel(DateTime(2026, 8, 17, 8), now: now),
      'Monday',
    );
    expect(
      DateFormatters.createdSectionLabel(DateTime(2026, 8, 1), now: now),
      'Aug 1',
    );
    expect(
      DateFormatters.createdSectionLabel(DateTime(2025, 8, 20), now: now),
      'Aug 20, 2025',
    );
  });

  test('dueLabel covers relative, weekday, and absolute dates', () {
    expect(
      DateFormatters.dueLabel(DateTime(2026, 8, 20, 9), now: now),
      'Today',
    );
    expect(
      DateFormatters.dueLabel(DateTime(2026, 8, 21, 8), now: now),
      'Tomorrow',
    );
    expect(DateFormatters.dueLabel(DateTime(2026, 8, 19), now: now), 'Overdue');
    expect(
      DateFormatters.dueLabel(
        DateTime(2026, 8, 19),
        now: now,
        markOverdue: false,
      ),
      'Aug 19',
    );
    expect(DateFormatters.dueLabel(DateTime(2026, 8, 24), now: now), 'Monday');
    expect(DateFormatters.dueLabel(DateTime(2026, 9, 3), now: now), 'Sep 3');
    expect(
      DateFormatters.dueLabel(DateTime(2027, 1, 2), now: now),
      'Jan 2, 2027',
    );
  });
}
