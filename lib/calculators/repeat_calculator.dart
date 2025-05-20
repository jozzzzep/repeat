abstract class RepeatCalculator {
  final DateTime previous;
  DateTime get next;
  bool get isPast => next.isBefore(DateTime.now());
  const RepeatCalculator({required this.previous});
}
