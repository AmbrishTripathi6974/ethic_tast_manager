import 'package:intl/intl.dart';

abstract final class DateFormatters {
  static final DateFormat medium = DateFormat.yMMMd();
  static final DateFormat mediumWithTime = DateFormat.yMMMd().add_jm();
  static final DateFormat weekday = DateFormat.EEEE();
  static final DateFormat monthDay = DateFormat.MMMd();

  static String date(DateTime value) => medium.format(value.toLocal());

  static String dateTime(DateTime value) =>
      mediumWithTime.format(value.toLocal());

  static DateTime calendarDay(DateTime value) {
    final local = value.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  static String dueLabel(
    DateTime due, {
    DateTime? now,
    bool markOverdue = true,
  }) {
    final today = calendarDay(now ?? DateTime.now());
    final day = calendarDay(due);
    final diff = day.difference(today).inDays;
    if (diff < 0 && markOverdue) {
      return 'Overdue';
    }
    if (diff == 0) {
      return 'Today';
    }
    if (diff == 1) {
      return 'Tomorrow';
    }
    if (diff >= 2 && diff <= 6) {
      return weekday.format(day);
    }
    if (day.year == today.year) {
      return monthDay.format(day);
    }
    return medium.format(day);
  }

  static String createdSectionLabel(DateTime createdAt, {DateTime? now}) {
    final today = calendarDay(now ?? DateTime.now());
    final day = calendarDay(createdAt);
    final diff = today.difference(day).inDays;
    if (diff == 0) {
      return 'Today';
    }
    if (diff == 1) {
      return 'Yesterday';
    }
    if (diff >= 2 && diff <= 6) {
      return weekday.format(day);
    }
    if (day.year == today.year) {
      return monthDay.format(day);
    }
    return medium.format(day);
  }
}
