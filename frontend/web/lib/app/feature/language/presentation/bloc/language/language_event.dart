part of 'language_bloc.dart';

@freezed
class LanguageEvent with _$LanguageEvent {
  const factory LanguageEvent.fetchLanguages() = _FetchLanguages;
  const factory LanguageEvent.saveLanguage() = _SaveLanguage;
  const factory LanguageEvent.selectLanguage(Language language) = _SelectLanguage;
  const factory LanguageEvent.fetchTranslations(String key) = _FetchTranslations;
}
