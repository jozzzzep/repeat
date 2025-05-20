import 'package:repeat/repeat.dart';

class DurationRepeatCalculator extends RepeatCalculator {
  final Duration interval;

  @override
  DateTime get next => previous.add(interval);

  const DurationRepeatCalculator({
    required super.previous,
    required this.interval,
  });
}
