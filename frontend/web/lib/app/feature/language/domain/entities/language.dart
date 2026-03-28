import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Language extends Equatable {
  const Language({
    required this.id,
    required this.languageCode,
    required this.languageName,
    required this.translation,
    required this.bgColour,
    required this.textColour,
    this.isSuggested = false,
  });

  final int id;
  final String languageCode;
  final String languageName;
  final String translation;
  final String bgColour;
  final String textColour;
  final bool isSuggested;

  @override
  List<Object?> get props => [
        id,
        languageCode,
        languageName,
        translation,
        bgColour,
        textColour,
        isSuggested,
      ];

  Color get bgColor => _parseHexColor(bgColour);

  Color get textColor => _parseHexColor(textColour);

  Color _parseHexColor(String hexColor) {
    final buffer = StringBuffer();
    if (hexColor.length == 6 || hexColor.length == 7) buffer.write('ff');
    buffer.write(hexColor.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
