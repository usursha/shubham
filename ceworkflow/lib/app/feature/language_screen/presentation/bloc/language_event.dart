
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

class LanguageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadLanguageEvent extends LanguageEvent {
  LoadLanguageEvent();
}

class SelectLanguageEvent extends LanguageEvent {
  final String selectedLanguage;
  SelectLanguageEvent({required this.selectedLanguage});
}
