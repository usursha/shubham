import 'package:intl/intl.dart';
import 'package:monitoring/common_libs.dart';

extension DateTimeExtension on DateTime {
  String get hhmma => DateFormat('hh:mm a').format(this);
  String get HHmm => DateFormat('HH:mm').format(this);
}
