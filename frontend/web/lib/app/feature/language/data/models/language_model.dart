import 'package:flutter/material.dart';
import 'package:ops360/app/feature/language/domain/entities/language.dart';

class LanguageModel extends Language {
  const LanguageModel({
    required super.id,
    required super.languageCode,
    required super.languageName,
    required super.translation,
    required super.bgColour,
    required super.textColour,
    super.isSuggested = false,
  });

  factory LanguageModel.fromJson(Map<String, dynamic> json) => LanguageModel(
        id: json['id'] as int,
        languageCode: json['languageCode'] as String,
        languageName: json['languageName'] as String,
        translation: json['translation'] as String,
        bgColour: json['bgColour'] as String,
        textColour: json['textColour'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'languageCode': languageCode,
        'languageName': languageName,
        'translation': translation,
        'bgColour': bgColour,
        'textColour': textColour,
        'isSuggested': isSuggested,
      };

  LanguageModel copyWith({
    int? id,
    String? languageCode,
    String? languageName,
    String? translation,
    String? bgColour,
    String? textColour,
    bool? isSuggested,
  }) {
    return LanguageModel(
      id: id ?? this.id,
      languageCode: languageCode ?? this.languageCode,
      languageName: languageName ?? this.languageName,
      translation: translation ?? this.translation,
      bgColour: bgColour ?? this.bgColour,
      textColour: textColour ?? this.textColour,
      isSuggested: isSuggested ?? this.isSuggested,
    );
  }

  @override
  List<Object?> get props => [
        id,
        languageCode,
        languageName,
        translation,
        bgColour,
        textColour,
        isSuggested
      ];

}
