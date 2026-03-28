import 'dart:convert';
import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String get hhmma => DateFormat("hh:mm a").format(this);
  String get yyyyMMdd => DateFormat("yyyy-MM-dd").format(this);
  String get ddMMMyyyy => DateFormat("dd MMM yyyy").format(this);
}

extension DateTimeNullExtension on DateTime? {
  String get ddMMMyyyy => this == null ? "" : DateFormat("dd MMM yyyy").format(this!);
}
