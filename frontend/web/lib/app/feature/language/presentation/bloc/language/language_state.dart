part of 'language_bloc.dart';

@freezed
sealed class LanguageState with _$LanguageState {
  const factory LanguageState({
    @Default([]) List<Language> suggestedLanguages,
    @Default([]) List<Language> allLanguages,
    @Default(null) String? errorMessages,
    @Default(BlocStatus.initial) BlocStatus status,
    @Default(BlocStatus.initial) BlocStatus saveLanguageStatus,
    @Default(null) Language? selectedLanguage,
// Translation Entities
// AvailabilityOfChannelExecutivesPageTranslation? availabilityOfChannelExecutivesPage,
// IndexOfCEsTranslation? indexOfCEs,
CEProfilePageTranslation? ceProfilePage,
InitiateCEMappingTranslation? initiateCEMapping,
InitiateTemporaryCEMappingTranslation? initiateTemporaryCEMapping,
IndexOfTemporaryMappedCETranslation? indexOfTemporaryMappedCE,
ExpiringTemporaryMappingAlertNotificationAdvanceTranslation? expiringTemporaryMappingAlert,
IndexOfATMTranslation? indexOfATM,
IndexOfTicketsTranslation? indexOfTickets,
// ReportTranslation? report,
LeaderboardTranslation? leaderboard,
// TeamLeaderboardTranslation? teamLeaderboard,
// MyScorecardTranslation? myScorecard,
NotificationsTranslation? notifications,
ProfilePageTranslation? profilePage,
// ChangePasswordTranslation? changePassword,
// ChangeLanguageTranslation? changeLanguage,
// HelpAndFAQTranslation? helpAndFAQ,
// PrivacyTTCTranslation? privacyTTC,
// LogOutTranslation? logOut,
MyScoreCardNavigationTranslation? myScoreCardNavigation,
ProfileNavigationTranslation? profileNavigation,
ProfileChangeLanguageTranslation? profileChangeLanguage,
LoginPageTranslation? loginPage,
VerifyPageTranslation? verifyPage,
ForgotPasswordTranslation? forgotPassword,
ResetPasswordTranslation? resetPassword,
DashboardMenuTranslation? dashboardMenu,
DashboardPageTranslation? dashboardPage,

  }) = _LanguageState;
}
