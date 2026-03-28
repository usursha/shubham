import 'package:ceworkflow/app/feature/language_screen/data/models/language_response_model.dart';
import 'package:equatable/equatable.dart';

class LanguageEntity extends Equatable {
  final List<LanguageResponseModel> languageList;

  const LanguageEntity({required this.languageList});

  @override
  List<Object?> get props => [languageList];
}
