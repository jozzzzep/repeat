extension DateTimeAddYearsExtension on DateTime {
  DateTime addYears(int years) {
    final newYear = this.year + years;
    final newMonth = this.month;

    final lastDayOfMonth = DateTime(newYear, newMonth + 1, 0).day;
    final newDay = this.day.clamp(1, lastDayOfMonth);

    return DateTime(newYear, newMonth, newDay);
  }
}

extension DateTimeAddWeeksExtension on DateTime {
  DateTime addWeeks(int weeks) {
    return add(Duration(days: weeks * 7));
  }
}

extension DateTimeAddDaysExtension on DateTime {
  DateTime addDays(int days) {
    return add(Duration(days: days));
  }
}

extension DateTimeAddHoursExtension on DateTime {
  DateTime addHours(int hours) {
    return add(Duration(hours: hours));
  }
}

extension DateTimeAddMinutesExtension on DateTime {
  DateTime addMinutes(int minutes) {
    return add(Duration(minutes: minutes));
  }
}

extension DateTimeAddSecondsExtension on DateTime {
  DateTime addSeconds(int seconds) {
    return add(Duration(seconds: seconds));
  }
}

extension DateTimeAddMillisecondsExtension on DateTime {
  DateTime addMilliseconds(int milliseconds) {
    return add(Duration(milliseconds: milliseconds));
  }
}
