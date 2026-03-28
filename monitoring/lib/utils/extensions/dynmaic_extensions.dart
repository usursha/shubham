extension DynamicExtensions on dynamic {
  bool get isListNullOrEmpty {
    if (this == null) return false;
    if (this is List && this.isEmpty) return false;
    return true;
  }
}
