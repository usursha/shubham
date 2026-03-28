extension NumExtensions on num {
  String toEmptyString([int? val]) {
    if (val != null && this == val) return "";
    if (this == -1) return "";
    return toString();
  }
}
