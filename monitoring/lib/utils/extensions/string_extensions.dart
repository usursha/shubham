import 'package:intl/intl.dart';
import 'package:monitoring/common_libs.dart';

extension StringExtension on String {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  Color get fromHex {
    final buffer = StringBuffer();
    if (length == 6 || length == 7) buffer.write('ff');
    buffer.write(replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  String get formatTime {
    if (isEmpty) return 'N/A';
    var parsedDate = DateTime.tryParse(this);
    if (parsedDate == null) return 'N/A';

    return DateFormat('dd/MM/yyyy - hh:mm:ss a').format(parsedDate);
  }

  String get trimDouble {
    var res = double.tryParse(this);
    if (res == null) return 'N/A';
    var trimmed = res.toStringAsFixed(2);
    return trimmed;
  }

  String get yyyyMMddHHmm =>
      DateFormat('yyyy-MM-dd HH:mm').format(DateTime.parse(this));
}

extension GeneralStringOps on String? {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  Color get fromHex {
    if (this == null) return Colors.white;
    final buffer = StringBuffer();
    if (this!.length == 6 || this!.length == 7) buffer.write('ff');
    buffer.write(this!.replaceFirst('#', '').replaceFirst('0x', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  String get formatTime {
    if (this == null) return 'N/A';
    if (this!.isEmpty) return 'N/A';
    var parsedDate = DateTime.tryParse(this!);
    if (parsedDate == null) return 'N/A';

    return DateFormat('dd/MM/yyyy - hh:mm:ss a').format(parsedDate);
  }

  // String get formatTime => this == null  ? 'N/A' : DateFormat('dd/mm/yy hh:MM:ss').format(DateTime.tryParse(this!) ?? DateTime.now());

  bool get isNull => switch (this) { _? => false, _ => true };

  String get isNullOrEmptyNA =>
      this != null && this!.isNotEmpty ? this! : 'N/A';

  bool get isNotNull => !isNull;

  bool get withChars => isNotNull && this!.trim().isNotEmpty;

  bool get withoutChars => isNotNull && !withChars;

  bool get isNullOrWithoutChars => isNull || withoutChars;

  bool get isNotNullAndWithChars => isNotNull && withChars;

  String get toPascalCase =>
      this!.substring(0, 1).toUpperCase() + this!.substring(1);

  String orDefault(String val) {
    return isNull ? val : this!;
  }

  DateTime? get toDateTime => DateTime.tryParse(toString());
}
