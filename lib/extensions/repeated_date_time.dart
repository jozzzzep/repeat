import 'package:repeat/repeat.dart';

extension RepeatedDateTimeX on DateTime {
  Repeated get repeat {
    return Repeated(previous: this);
  }
}
