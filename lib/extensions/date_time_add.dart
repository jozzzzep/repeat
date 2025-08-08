import 'package:repeat/repeat.dart';

extension DateTimeAddX on DateTime {
  DateTime addMilliseconds(int milliseconds) =>
      add(Duration(milliseconds: milliseconds));

  DateTime addSeconds(int seconds) => add(Duration(seconds: seconds));

  DateTime addMinutes(int minutes) => add(Duration(minutes: minutes));

  DateTime addHours(int hours) => add(Duration(hours: hours));

  DateTime addDays(int days) => add(Duration(days: days));

  DateTime addWeeks(int weeks) => add(Duration(days: weeks * 7));

  DateTime addMonths(int months) => this.repeat.months(months).next;

  DateTime addYears(int years) => this.repeat.years(years).next;

  DateTime get addMillisecond => addMilliseconds(1);

  DateTime get addSecond => addSeconds(1);

  DateTime get addMinute => addMinutes(1);

  DateTime get addHour => addHours(1);

  DateTime get addDay => addDays(1);

  DateTime get addWeek => addWeeks(1);

  DateTime get addMonth => addMonths(1);

  DateTime get addYear => addYears(1);
}
