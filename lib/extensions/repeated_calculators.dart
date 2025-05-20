import 'package:repeat/repeat.dart';

extension RepeatedCalculatorsX on Repeated {
  RepeatCalculator duration(Duration duration) =>
      DurationRepeatCalculator(previous: previous, interval: duration);

  RepeatCalculator milliseconds(int milliseconds) =>
      duration(Duration(milliseconds: milliseconds));

  RepeatCalculator seconds(int seconds) => duration(Duration(seconds: seconds));

  RepeatCalculator minutes(int minutes) => duration(Duration(minutes: minutes));

  RepeatCalculator hours(int hours) => duration(Duration(hours: hours));

  RepeatCalculator days(int days) => duration(Duration(days: days));

  RepeatCalculator weeks(int weeks) => duration(Duration(days: weeks * 7));

  RepeatCalculator months(int months) =>
      MonthsRepeatCalculator(previous: previous, months: months);

  RepeatCalculator years(int years) =>
      YearsRepeatCalculator(previous: previous, years: years);
}
