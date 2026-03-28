import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_atm_atm_details_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_atm_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_ce_tr_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_temporary_mapped_ce_tr_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_call_history_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_down_ticket_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_filters_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_gallery_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_incident_ticket_details_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_incident_ticket_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_site_visit_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_ticket_details_model.dart';
import 'package:ops360/app/feature/language/data/models/index_of_tickets_ticket_history_model.dart';
import 'package:ops360/app/feature/language/data/models/initiate_ce_mapping_tr_model.dart';
import 'package:ops360/app/feature/language/data/models/initiate_temporary_mapping_tr_model.dart';
import 'package:ops360/app/feature/language/data/models/language_page_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/leaderboard_profile_details_model.dart';
import 'package:ops360/app/feature/language/data/models/leaderboard_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/login_page_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/my_score_card_navigation_model.dart';
import 'package:ops360/app/feature/language/data/models/notifications_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/profile_navigation_model.dart';
import 'package:ops360/app/feature/language/data/models/profile_page_model.dart';
import 'package:ops360/app/feature/language/data/models/report_down_tickets_model.dart';
import 'package:ops360/app/feature/language/data/models/report_uptime_and_transaction_progress_atm_model.dart';
import 'package:ops360/app/feature/language/data/models/reset_password_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/team_leader_translation_model.dart';
import 'package:ops360/app/feature/language/data/models/verify_page_transalation_model.dart';
import 'package:ops360/app/feature/language/domain/entities/atm_details_gallery_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/atm_details_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/atm_tickets_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/ce_profile_page_tr.dart';
import 'package:ops360/app/feature/language/domain/entities/dashboard_menu_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/dashboard_page_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/expiring_temporary_mapping_alert_notification_advance_tr.dart';
import 'package:ops360/app/feature/language/domain/entities/forgot_password_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/help_and_faq_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_atm_atm_details_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_atm_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_temporary_mapped_ce_tr.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_call_history_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_down_ticket_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_filters_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_gallery_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_incident_ticket_details_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_incident_ticket_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_site_visit_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_ticket_details_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_ticket_history_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/index_of_tickets_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/initiate_ce_mapping_tr.dart';
import 'package:ops360/app/feature/language/domain/entities/initiate_temprory_ce_mapping_tr.dart';
import 'package:ops360/app/feature/language/domain/entities/leaderboard_profile_details_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/leaderboard_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/login_page_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/my_score_card_navigation_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/notifications_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/profile_change_language_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/profile_change_password_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/profile_navigation_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/profile_page_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/report_down_tickets_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/report_uptime_and_transaction_progress_atm_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/reset_password_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/team_leader_translation.dart';
import 'package:ops360/app/feature/language/domain/entities/verify_page_translation.dart';
import '../../../../../../Data/Local/shared_preference.dart';

import '../../../../../core/constants/app_translation_keys.dart';
import '../../../../atm_details/data/models/atm_details_model.dart';
import '../../../data/models/atm_details_gallery_translation_model.dart';
import '../../../data/models/atm_tickets_translation_model.dart';
import '../../../data/models/ce_profile_page_tr_model.dart';
import '../../../data/models/dashboard_menu_tr_model.dart';
import '../../../data/models/expiring_temporary_mapping_alert_notification_advance_model.dart';
import '../../../data/models/forgot_password_translation_model.dart';
import '../../../data/models/help_and_faq_model.dart';
import '../../../data/models/profile_change_language_model.dart';
import '../../../data/models/profile_change_password_model.dart';
import '../../../domain/entities/index_of_ce_tr.dart';
import '../../../domain/entities/language.dart';
import '../../../domain/usecases/get_langauge_usecase.dart';
import '../../../domain/usecases/get_translations_usecase.dart';

part 'language_event.dart';
part 'language_state.dart';
part 'language_bloc.freezed.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc(
    this._getLangaugeUsecase,
    this._getTranslationsUsecase,
  ) : super(const LanguageState()) {
    on<_FetchLanguages>(_onFetchLanguages);
    on<_SaveLanguage>(_onSaveLanguage);
    on<_SelectLanguage>(_onSelectLanguage);
    on<_FetchTranslations>(_onFetchTranslations);
  }

  final GetLangaugeUsecase _getLangaugeUsecase;
  final GetTranslationsUsecase _getTranslationsUsecase;

  FutureOr<void> _onFetchLanguages(
      _FetchLanguages event, Emitter<LanguageState> emit) async {
    try {
      final selectedPref =
          await SharedPrefUtils.getString('user_language') ?? 'en';
      emit(state.copyWith(status: BlocStatus.loading));
      final result = await _getLangaugeUsecase(params: UseCaseRequestModel());
      result.fold((l) {
        emit(state.copyWith(
            status: BlocStatus.success, errorMessages: l.message));
      }, (r) {
        emit(
          state.copyWith(
              status: BlocStatus.success,
              allLanguages: List.from(r.where((e) => !e.isSuggested).toList()),
              suggestedLanguages:
                  List.from(r.where((e) => e.isSuggested).toList()),
              selectedLanguage: r.firstWhere(
                  (e) => e.languageCode.toLowerCase() == selectedPref)),
        );
      });
    } catch (e) {
      emit(state.copyWith(status: BlocStatus.error));
    }
  }

  FutureOr<void> _onSaveLanguage(
      _SaveLanguage event, Emitter<LanguageState> emit) async {
    if (state.selectedLanguage == null) return;
    await SharedPrefUtils.saveString(
        'user_language', state.selectedLanguage!.languageCode);
  }

  FutureOr<void> _onSelectLanguage(
      _SelectLanguage event, Emitter<LanguageState> emit) async {
    try {
      emit(state.copyWith(saveLanguageStatus: BlocStatus.loading));
      await SharedPrefUtils.saveString(
          'user_language', event.language.languageCode);
      emit(state.copyWith(
          saveLanguageStatus: BlocStatus.success,
          selectedLanguage: event.language));
    } catch (e) {
      emit(state.copyWith(saveLanguageStatus: BlocStatus.error));
    }
  }

  FutureOr<void> _onFetchTranslations(
      _FetchTranslations event, Emitter<LanguageState> emit) async {
    emit(state.copyWith(status: BlocStatus.loading));
    try {
      final result = await _getTranslationsUsecase(
          params: UseCaseRequestModel(query: {'page-name': event.key}));
      result.fold((l) {}, (r) {
        final parsed = parseTranslationsByKey(event.key, r);

        if (parsed == null) {
          emit(state.copyWith(
            status: BlocStatus.error,
            errorMessages: "Unknown translation key: ${event.key}",
          ));
          return;
        }

        switch (event.key) {
  // case AppTranslationsKeys.availabilityOfChannelExecutivesPage:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       availabilityOfChannelExecutivesPage:
  //           parsed as AvailabilityOfChannelExecutivesPageTranslationModel));
  //   break;
  // case AppTranslationsKeys.indexOfCEs:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       indexOfCEs: parsed as IndexOfCEsTranslationModel));
  //   break;
  case AppTranslationsKeys.ceProfilePage:
    emit(state.copyWith(
        status: BlocStatus.success,
        ceProfilePage: parsed as CEProfilePageTranslationModel));
    break;
  case AppTranslationsKeys.initiateCEMapping:
    emit(state.copyWith(
        status: BlocStatus.success,
        initiateCEMapping: parsed as InitiateCEMappingTranslationModel));
    break;
  case AppTranslationsKeys.initiateTemporaryCEMapping:
    emit(state.copyWith(
        status: BlocStatus.success,
        initiateTemporaryCEMapping:
            parsed as InitiateTemporaryCEMappingTranslationModel));
    break;
  // case AppTranslationsKeys.indexOfTemporaryMappedCE:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       indexOfTemporaryMappedCE:
  //           parsed as IndexOfTemporaryMappedCETranslationModel));
  //   break;
  case AppTranslationsKeys.expiringTemporaryMappingAlertNotificationAdvance:
    emit(state.copyWith(
        status: BlocStatus.success,
        expiringTemporaryMappingAlert:
            parsed as ExpiringTemporaryMappingAlertNotificationAdvanceTranslationModel));
    break;
  // case AppTranslationsKeys.indexOfATM:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       indexOfATM: parsed as IndexOfATMTranslationModel));
  //   break;
  // case AppTranslationsKeys.indexOfTickets:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       indexOfTickets: parsed as IndexOfTicketsTranslationModel));
  //   break;
  // case AppTranslationsKeys.report:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       report: parsed as ReportTranslationModel));
  //   break;
  case AppTranslationsKeys.leaderboard:
    emit(state.copyWith(
        status: BlocStatus.success,
        leaderboard: parsed as LeaderboardModel));
    break;
  // case AppTranslationsKeys.teamLeaderboard:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       teamLeaderboard: parsed as TeamLeaderboardTranslationModel));
  //   break;
  // case AppTranslationsKeys.myScorecard:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       myScorecard: parsed as MyScorecardTranslationModel));
  //   break;
  case AppTranslationsKeys.notifications:
    emit(state.copyWith(
        status: BlocStatus.success,
        notifications: parsed as NotificationsModel));
    break;
  case AppTranslationsKeys.profilePage:
    emit(state.copyWith(
        status: BlocStatus.success,
        profilePage: parsed as ProfilePageModel));
    break;
  // case AppTranslationsKeys.changePassword:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       changePassword: parsed as ChangePasswordModel));
  //   break;
  // case AppTranslationsKeys.changeLanguage:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       changeLanguage: parsed as ChangeLanguageModel));
  //   break;
  // case AppTranslationsKeys.helpAndFAQ:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       helpAndFAQ: parsed as HelpAndFAQModel));
  //   break;
  // case AppTranslationsKeys.privacyTTC:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       privacyTTC: parsed as PrivacyTTCModel));
  //   break;
  // case AppTranslationsKeys.logOut:
  //   emit(state.copyWith(
  //       status: BlocStatus.success,
  //       logOut: parsed as LogOutModel));
  //   break;
  case AppTranslationsKeys.myScoreCardNavigation:
    emit(state.copyWith(
        status: BlocStatus.success,
        myScoreCardNavigation:
            parsed as MyScoreCardNavigationModel));
    break;
  case AppTranslationsKeys.profileNavigation:
    emit(state.copyWith(
        status: BlocStatus.success,
        profileNavigation: parsed as ProfileNavigationModel));
    break;
  case AppTranslationsKeys.profileChangeLanguage:
    emit(state.copyWith(
        status: BlocStatus.success,
        profileChangeLanguage:
            parsed as ProfileChangeLanguageModel));
    break;
  case AppTranslationsKeys.loginPage:
    emit(state.copyWith(
        status: BlocStatus.success,
        loginPage: parsed as LoginPageTranslationModel));
    break;
  case AppTranslationsKeys.verifyPage:
    emit(state.copyWith(
        status: BlocStatus.success,
        verifyPage: parsed as VerifyPageTranslationModel));
    break;
  case AppTranslationsKeys.forgotPassword:
    emit(state.copyWith(
        status: BlocStatus.success,
        forgotPassword: parsed as ForgotPasswordTranslationModel));
    break;
  case AppTranslationsKeys.resetPassword:
    emit(state.copyWith(
        status: BlocStatus.success,
        resetPassword: parsed as ResetPasswordTranslationModel));
    break;
  case AppTranslationsKeys.dashboardMenu:
    emit(state.copyWith(
        status: BlocStatus.success,
        dashboardMenu: parsed as DashboardMenuTranslationModel));
    break;
  case AppTranslationsKeys.dashboardPage:
    emit(state.copyWith(
        status: BlocStatus.success,
        dashboardPage: parsed as DashboardPageTranslationModel));
    break;
  default:
    emit(state.copyWith(
        status: BlocStatus.error,
        errorMessages: 'Unhandled translation key: ${event.key}'));
    break;
}

     
      });
    } catch (e) {
      emit(state.copyWith(
          status: BlocStatus.error, errorMessages: e.toString()));
    }
  }
}

dynamic parseTranslationsByKey(String key, Map<String, dynamic> json) {
  switch (key) {
    // case AppTranslationsKeys.availabilityOfChannelExecutivesPage:
    //   return AvailabilityOfChannelExecutivesPageTranslationModel.fromJson(json);
    // case AppTranslationsKeys.indexOfCEs:
    //   return IndexOfCEsTranslationModel.fromJson(json);
    case AppTranslationsKeys.ceProfilePage:
      return CEProfilePageTranslationModel.fromJson(json);
    case AppTranslationsKeys.initiateCEMapping:
      return InitiateCEMappingTranslationModel.fromJson(json);
    case AppTranslationsKeys.initiateTemporaryCEMapping:
      return InitiateTemporaryCEMappingTranslationModel.fromJson(json);
    case AppTranslationsKeys.indexOfTemporaryMappedCE:
      return IndexOfTemporaryMappedCETranslationModel.fromJson(json);
    case AppTranslationsKeys.expiringTemporaryMappingAlertNotificationAdvance:
      return ExpiringTemporaryMappingAlertNotificationAdvanceTranslationModel.fromJson(json);
    case AppTranslationsKeys.indexOfATM:
      return IndexOfATMTranslationModel.fromJson(json);
    // case AppTranslationsKeys.indexOfTickets:
    //   return IndexOfTicketsTranslationModel.fromJson(json);
    // case AppTranslationsKeys.report:
    //   return ReportTranslationModel.fromJson(json);
    case AppTranslationsKeys.leaderboard:
      return LeaderboardModel.fromJson(json);
    // case AppTranslationsKeys.teamLeaderboard:
    //   return TeamLeaderboardTranslationModel.fromJson(json);
    // case AppTranslationsKeys.myScorecard:
    //   return MyScorecardTranslationModel.fromJson(json);
    case AppTranslationsKeys.notifications:
      return NotificationsModel.fromJson(json);
    case AppTranslationsKeys.profilePage:
      return ProfilePageModel.fromJson(json);
    // case AppTranslationsKeys.changePassword:
    //   return ChangePasswordModel.fromJson(json);
    // case AppTranslationsKeys.changeLanguage:
    //   return ChangeLanguageModel.fromJson(json);
    // case AppTranslationsKeys.helpAndFAQ:
    //   return HelpAndFAQModel.fromJson(json);
    // case AppTranslationsKeys.privacyTTC:
    //   return PrivacyTTCModel.fromJson(json);
    // case AppTranslationsKeys.logOut:
    //   return LogOutModel.fromJson(json);
    case AppTranslationsKeys.myScoreCardNavigation:
      return MyScoreCardNavigationModel.fromJson(json);
    case AppTranslationsKeys.profileNavigation:
      return ProfileNavigationModel.fromJson(json);
    case AppTranslationsKeys.profileChangeLanguage:
      return ProfileChangeLanguageModel.fromJson(json);
    case AppTranslationsKeys.loginPage:
      return LoginPageTranslationModel.fromJson(json);
    case AppTranslationsKeys.verifyPage:
      return VerifyPageTranslationModel.fromJson(json);
    case AppTranslationsKeys.forgotPassword:
      return ForgotPasswordTranslationModel.fromJson(json);
    case AppTranslationsKeys.resetPassword:
      return ResetPasswordTranslationModel.fromJson(json);
    case AppTranslationsKeys.dashboardMenu:
      return DashboardMenuTranslationModel.fromJson(json);
    case AppTranslationsKeys.dashboardPage:
      return DashboardPageTranslationModel.fromJson(json);
    default:
      return null;
  }
}
