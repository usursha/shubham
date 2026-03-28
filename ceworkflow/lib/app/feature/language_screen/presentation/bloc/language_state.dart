import 'package:ceworkflow/app/feature/language_screen/domain/entities/language_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class LanguageState extends Equatable {
  final BlocStatus status;
  final String errorMsg;
  final LanguageEntity? languageEntity;
  final String selectedLanguage;

  const LanguageState({
    this.status = BlocStatus.initial,
    this.errorMsg = '',
    this.languageEntity,
    this.selectedLanguage = "",
  });

  @override
  List<Object?> get props => [
    status,
    languageEntity,
    errorMsg,
    selectedLanguage
  ];

  LanguageState copyWith({
    BlocStatus? status,
    String? errorMsg,
    LanguageEntity? languageEntity,
    String? selectedLanguage
  }) {
    return LanguageState(
      status: status ?? this.status,
      languageEntity: languageEntity ?? this.languageEntity,
      errorMsg: errorMsg ?? this.errorMsg,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
    );
  }
}

