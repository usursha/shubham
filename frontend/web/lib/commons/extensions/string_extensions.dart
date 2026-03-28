import 'dart:convert';

extension StringOps on String {
  Map<String, dynamic> get json => jsonDecode(this);

  String get addRupeeSymbol {
    if (isEmpty) return "";
    return "₹ $this";
  }

  String? get toNullIfEmpty => isEmpty ? null : this;
}

extension GeneralStringOps on String? {
  bool get isNull => switch (this) { _? => false, _ => true };

  bool get isNotNull => !isNull;

  bool get withChars => isNotNull && this!.trim().isNotEmpty;

  bool get withoutChars => isNotNull && !withChars;

  bool get isNullOrWithoutChars => isNull || withoutChars;

  bool get isNotNullAndWithChars => isNotNull && withChars;

  String get nullOrEmptyToNA {
    if (this == null) return "N/A";
    if (this!.isEmpty) return "N/A";
    return this!;
  }

  dynamic get toIntOrNA {
    if ('N/A' == nullOrEmptyToNA) return nullOrEmptyToNA;
    if (int.tryParse(this!) == null) return "N/A";
    return int.parse(this!);
  }

  int get toInt {
    return int.tryParse(this!) ?? -1;
  }

  String toEmpty([String? val]) {
    if (this == val) return "";
    if (this!.isEmpty) return "";
    return this!;
  }

  String get addRupeeSymbol {
    if (this == null) return "";
    if (this!.isEmpty) return "";
    return "₹ ${this!}";
  }

  String get addPercentSymbol {
    if (this == null) return "";
    if (this!.isEmpty) return "";
    if (this == 'N/A') return "N/A";
    return "${this!}%";
  }

  String get toPascalCase => this!.substring(0, 1).toUpperCase() + this!.substring(1);

  String orDefault(String val) {
    return isNull ? val : this!;
  }

  DateTime? get toDateTime => DateTime.tryParse(toString());

  String get toEmptyPercentage => this != null && this!.isEmpty ? '0.0' : this!;

  // String? get toNullIfEmpty => this == null || this!.isEmpty ? null: this;
}
