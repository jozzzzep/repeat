import 'package:repeat/repeat.dart';

class MonthsRepeatCalculator extends RepeatCalculator {
  final int months;

  @override
  DateTime get next {
    final totalMonths = previous.year * 12 + (previous.month - 1) + months;
    final newYear = totalMonths ~/ 12;
    final newMonth = (totalMonths % 12) + 1;

    final lastDayOfMonth = DateTime(newYear, newMonth + 1, 0).day;
    final newDay = previous.day.clamp(1, lastDayOfMonth);

    return DateTime(newYear, newMonth, newDay);
  }

  const MonthsRepeatCalculator({required super.previous, required this.months});
}
