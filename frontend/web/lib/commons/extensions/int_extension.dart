import 'dart:convert';

extension IntExtension on int {
  String get toNaIfEmptyOrNull {
    if (this == -1) return 'N/A';
    return toString();
  }

  bool get isNullOrEmpty {
    return this == -1;
  }
}
