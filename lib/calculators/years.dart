import 'package:repeat/repeat.dart';

class YearsRepeatCalculator extends RepeatCalculator {
  final int years;

  @override
  DateTime get next {
    final newYear = previous.year + years;
    final newMonth = previous.month;

    final lastDayOfMonth = DateTime(newYear, newMonth + 1, 0).day;
    final newDay = previous.day.clamp(1, lastDayOfMonth);

    return DateTime(newYear, newMonth, newDay);
  }

  const YearsRepeatCalculator({
    required super.previous,
    required this.years,
  });
}
