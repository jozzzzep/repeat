extension DateTimeAddMonthsExtension on DateTime {
  DateTime addMonths(int months) {
    final totalMonths = year * 12 + (month - 1) + months;
    final newYear = totalMonths ~/ 12;
    final newMonth = (totalMonths % 12) + 1;

    final lastDayOfMonth = DateTime(newYear, newMonth + 1, 0).day;
    final newDay = day.clamp(1, lastDayOfMonth);

    return DateTime(newYear, newMonth, newDay);
  }
}
