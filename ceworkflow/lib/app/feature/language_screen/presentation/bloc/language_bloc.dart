
import 'package:bloc/bloc.dart';
import 'package:ceworkflow/app/feature/language_screen/domain/use_cases/language_usecase.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

import 'language_event.dart';
import 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageUseCase languageUseCase;

  LanguageBloc({required this.languageUseCase}) :
  super(const LanguageState(),) {
    on<LoadLanguageEvent>(loadLanguageEvent);
    on<SelectLanguageEvent>(selectLanguageEvent);
  }

  void selectLanguageEvent(SelectLanguageEvent event, Emitter<LanguageState> emit,) async
  {
    emit(state.copyWith(selectedLanguage: event.selectedLanguage),);
  }
  void loadLanguageEvent(LoadLanguageEvent event, Emitter<LanguageState> emit,) async
  {
    try {
        emit(state.copyWith(status: BlocStatus.loading),);
        var response = await languageUseCase.call(params: UseCaseRequestModel());
        response.fold(
          (fail) => emit(
            state.copyWith(
              status: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit(state.copyWith(
              status: BlocStatus.success,
                languageEntity: res,
              selectedLanguage: res.languageList.isEmpty ? "" : res.languageList.first.name,
              errorMsg: ""
            ),);
          }
        );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}