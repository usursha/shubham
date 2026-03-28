class TypeUtils {
  static double? tryParseDouble(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is double) {
      return value;
    }

    if (value is String) {
      return double.tryParse(value);
    }

    return null;
  }

  static int? tryParseInt(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is int) {
      return value;
    }

    if (value is String) {
      return int.tryParse(value);
    }

    return null;
  }

  static bool? tryParseBoolean(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is bool) {
      return value;
    }

    if (value is String) {
      try {
        return value.toLowerCase() == 'true';
      } catch (e) {
        return null;
      }
    }

    if (value is num) {
      return value > 0;
    }

    return null;
  }

  static String? tryParseString(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is String) {
      return value;
    }

    return value?.toString();
  }

  static dynamic tryParseDoubleOrSame(dynamic value) {
    return tryParseDouble(value) ?? value;
  }

  static dynamic tryParseIntOrSame(dynamic value) {
    return tryParseInt(value) ?? value;
  }

  static dynamic tryParseBooleanOrSame(dynamic value) {
    return tryParseBoolean(value) ?? value;
  }

  static dynamic tryParseStringOrSame(dynamic value) {
    return tryParseString(value) ?? value;
  }
}
