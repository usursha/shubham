// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'language_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LanguageEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LanguageEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LanguageEvent()';
  }
}

/// @nodoc
class $LanguageEventCopyWith<$Res> {
  $LanguageEventCopyWith(LanguageEvent _, $Res Function(LanguageEvent) __);
}

/// @nodoc

class _FetchLanguages implements LanguageEvent {
  const _FetchLanguages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _FetchLanguages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LanguageEvent.fetchLanguages()';
  }
}

/// @nodoc

class _SaveLanguage implements LanguageEvent {
  const _SaveLanguage();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _SaveLanguage);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LanguageEvent.saveLanguage()';
  }
}

/// @nodoc

class _SelectLanguage implements LanguageEvent {
  const _SelectLanguage(this.language);

  final Language language;

  /// Create a copy of LanguageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SelectLanguageCopyWith<_SelectLanguage> get copyWith =>
      __$SelectLanguageCopyWithImpl<_SelectLanguage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SelectLanguage &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @override
  int get hashCode => Object.hash(runtimeType, language);

  @override
  String toString() {
    return 'LanguageEvent.selectLanguage(language: $language)';
  }
}

/// @nodoc
abstract mixin class _$SelectLanguageCopyWith<$Res>
    implements $LanguageEventCopyWith<$Res> {
  factory _$SelectLanguageCopyWith(
          _SelectLanguage value, $Res Function(_SelectLanguage) _then) =
      __$SelectLanguageCopyWithImpl;
  @useResult
  $Res call({Language language});
}

/// @nodoc
class __$SelectLanguageCopyWithImpl<$Res>
    implements _$SelectLanguageCopyWith<$Res> {
  __$SelectLanguageCopyWithImpl(this._self, this._then);

  final _SelectLanguage _self;
  final $Res Function(_SelectLanguage) _then;

  /// Create a copy of LanguageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? language = null,
  }) {
    return _then(_SelectLanguage(
      null == language
          ? _self.language
          : language // ignore: cast_nullable_to_non_nullable
              as Language,
    ));
  }
}

/// @nodoc

class _FetchTranslations implements LanguageEvent {
  const _FetchTranslations(this.key);

  final String key;

  /// Create a copy of LanguageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FetchTranslationsCopyWith<_FetchTranslations> get copyWith =>
      __$FetchTranslationsCopyWithImpl<_FetchTranslations>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FetchTranslations &&
            (identical(other.key, key) || other.key == key));
  }

  @override
  int get hashCode => Object.hash(runtimeType, key);

  @override
  String toString() {
    return 'LanguageEvent.fetchTranslations(key: $key)';
  }
}

/// @nodoc
abstract mixin class _$FetchTranslationsCopyWith<$Res>
    implements $LanguageEventCopyWith<$Res> {
  factory _$FetchTranslationsCopyWith(
          _FetchTranslations value, $Res Function(_FetchTranslations) _then) =
      __$FetchTranslationsCopyWithImpl;
  @useResult
  $Res call({String key});
}

/// @nodoc
class __$FetchTranslationsCopyWithImpl<$Res>
    implements _$FetchTranslationsCopyWith<$Res> {
  __$FetchTranslationsCopyWithImpl(this._self, this._then);

  final _FetchTranslations _self;
  final $Res Function(_FetchTranslations) _then;

  /// Create a copy of LanguageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? key = null,
  }) {
    return _then(_FetchTranslations(
      null == key
          ? _self.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$LanguageState {
  List<Language> get suggestedLanguages;
  List<Language> get allLanguages;
  String? get errorMessages;
  BlocStatus get status;
  BlocStatus get saveLanguageStatus;
  Language? get selectedLanguage; // Translation Entities
// AvailabilityOfChannelExecutivesPageTranslation? availabilityOfChannelExecutivesPage,
// IndexOfCEsTranslation? indexOfCEs,
  CEProfilePageTranslation? get ceProfilePage;
  InitiateCEMappingTranslation? get initiateCEMapping;
  InitiateTemporaryCEMappingTranslation? get initiateTemporaryCEMapping;
  IndexOfTemporaryMappedCETranslation? get indexOfTemporaryMappedCE;
  ExpiringTemporaryMappingAlertNotificationAdvanceTranslation?
      get expiringTemporaryMappingAlert;
  IndexOfATMTranslation? get indexOfATM;
  IndexOfTicketsTranslation? get indexOfTickets; // ReportTranslation? report,
  LeaderboardTranslation?
      get leaderboard; // TeamLeaderboardTranslation? teamLeaderboard,
// MyScorecardTranslation? myScorecard,
  NotificationsTranslation? get notifications;
  ProfilePageTranslation?
      get profilePage; // ChangePasswordTranslation? changePassword,
// ChangeLanguageTranslation? changeLanguage,
// HelpAndFAQTranslation? helpAndFAQ,
// PrivacyTTCTranslation? privacyTTC,
// LogOutTranslation? logOut,
  MyScoreCardNavigationTranslation? get myScoreCardNavigation;
  ProfileNavigationTranslation? get profileNavigation;
  ProfileChangeLanguageTranslation? get profileChangeLanguage;
  LoginPageTranslation? get loginPage;
  VerifyPageTranslation? get verifyPage;
  ForgotPasswordTranslation? get forgotPassword;
  ResetPasswordTranslation? get resetPassword;
  DashboardMenuTranslation? get dashboardMenu;
  DashboardPageTranslation? get dashboardPage;

  /// Create a copy of LanguageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LanguageStateCopyWith<LanguageState> get copyWith =>
      _$LanguageStateCopyWithImpl<LanguageState>(
          this as LanguageState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LanguageState &&
            const DeepCollectionEquality()
                .equals(other.suggestedLanguages, suggestedLanguages) &&
            const DeepCollectionEquality()
                .equals(other.allLanguages, allLanguages) &&
            (identical(other.errorMessages, errorMessages) ||
                other.errorMessages == errorMessages) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.saveLanguageStatus, saveLanguageStatus) ||
                other.saveLanguageStatus == saveLanguageStatus) &&
            (identical(other.selectedLanguage, selectedLanguage) ||
                other.selectedLanguage == selectedLanguage) &&
            (identical(other.ceProfilePage, ceProfilePage) ||
                other.ceProfilePage == ceProfilePage) &&
            (identical(other.initiateCEMapping, initiateCEMapping) ||
                other.initiateCEMapping == initiateCEMapping) &&
            (identical(other.initiateTemporaryCEMapping, initiateTemporaryCEMapping) ||
                other.initiateTemporaryCEMapping ==
                    initiateTemporaryCEMapping) &&
            (identical(other.indexOfTemporaryMappedCE, indexOfTemporaryMappedCE) ||
                other.indexOfTemporaryMappedCE == indexOfTemporaryMappedCE) &&
            (identical(other.expiringTemporaryMappingAlert, expiringTemporaryMappingAlert) ||
                other.expiringTemporaryMappingAlert ==
                    expiringTemporaryMappingAlert) &&
            (identical(other.indexOfATM, indexOfATM) ||
                other.indexOfATM == indexOfATM) &&
            (identical(other.indexOfTickets, indexOfTickets) ||
                other.indexOfTickets == indexOfTickets) &&
            (identical(other.leaderboard, leaderboard) ||
                other.leaderboard == leaderboard) &&
            (identical(other.notifications, notifications) ||
                other.notifications == notifications) &&
            (identical(other.profilePage, profilePage) ||
                other.profilePage == profilePage) &&
            (identical(other.myScoreCardNavigation, myScoreCardNavigation) ||
                other.myScoreCardNavigation == myScoreCardNavigation) &&
            (identical(other.profileNavigation, profileNavigation) ||
                other.profileNavigation == profileNavigation) &&
            (identical(other.profileChangeLanguage, profileChangeLanguage) ||
                other.profileChangeLanguage == profileChangeLanguage) &&
            (identical(other.loginPage, loginPage) ||
                other.loginPage == loginPage) &&
            (identical(other.verifyPage, verifyPage) ||
                other.verifyPage == verifyPage) &&
            (identical(other.forgotPassword, forgotPassword) ||
                other.forgotPassword == forgotPassword) &&
            (identical(other.resetPassword, resetPassword) ||
                other.resetPassword == resetPassword) &&
            (identical(other.dashboardMenu, dashboardMenu) ||
                other.dashboardMenu == dashboardMenu) &&
            (identical(other.dashboardPage, dashboardPage) ||
                other.dashboardPage == dashboardPage));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(suggestedLanguages),
        const DeepCollectionEquality().hash(allLanguages),
        errorMessages,
        status,
        saveLanguageStatus,
        selectedLanguage,
        ceProfilePage,
        initiateCEMapping,
        initiateTemporaryCEMapping,
        indexOfTemporaryMappedCE,
        expiringTemporaryMappingAlert,
        indexOfATM,
        indexOfTickets,
        leaderboard,
        notifications,
        profilePage,
        myScoreCardNavigation,
        profileNavigation,
        profileChangeLanguage,
        loginPage,
        verifyPage,
        forgotPassword,
        resetPassword,
        dashboardMenu,
        dashboardPage
      ]);

  @override
  String toString() {
    return 'LanguageState(suggestedLanguages: $suggestedLanguages, allLanguages: $allLanguages, errorMessages: $errorMessages, status: $status, saveLanguageStatus: $saveLanguageStatus, selectedLanguage: $selectedLanguage, ceProfilePage: $ceProfilePage, initiateCEMapping: $initiateCEMapping, initiateTemporaryCEMapping: $initiateTemporaryCEMapping, indexOfTemporaryMappedCE: $indexOfTemporaryMappedCE, expiringTemporaryMappingAlert: $expiringTemporaryMappingAlert, indexOfATM: $indexOfATM, indexOfTickets: $indexOfTickets, leaderboard: $leaderboard, notifications: $notifications, profilePage: $profilePage, myScoreCardNavigation: $myScoreCardNavigation, profileNavigation: $profileNavigation, profileChangeLanguage: $profileChangeLanguage, loginPage: $loginPage, verifyPage: $verifyPage, forgotPassword: $forgotPassword, resetPassword: $resetPassword, dashboardMenu: $dashboardMenu, dashboardPage: $dashboardPage)';
  }
}

/// @nodoc
abstract mixin class $LanguageStateCopyWith<$Res> {
  factory $LanguageStateCopyWith(
          LanguageState value, $Res Function(LanguageState) _then) =
      _$LanguageStateCopyWithImpl;
  @useResult
  $Res call(
      {List<Language> suggestedLanguages,
      List<Language> allLanguages,
      String? errorMessages,
      BlocStatus status,
      BlocStatus saveLanguageStatus,
      Language? selectedLanguage,
      CEProfilePageTranslation? ceProfilePage,
      InitiateCEMappingTranslation? initiateCEMapping,
      InitiateTemporaryCEMappingTranslation? initiateTemporaryCEMapping,
      IndexOfTemporaryMappedCETranslation? indexOfTemporaryMappedCE,
      ExpiringTemporaryMappingAlertNotificationAdvanceTranslation?
          expiringTemporaryMappingAlert,
      IndexOfATMTranslation? indexOfATM,
      IndexOfTicketsTranslation? indexOfTickets,
      LeaderboardTranslation? leaderboard,
      NotificationsTranslation? notifications,
      ProfilePageTranslation? profilePage,
      MyScoreCardNavigationTranslation? myScoreCardNavigation,
      ProfileNavigationTranslation? profileNavigation,
      ProfileChangeLanguageTranslation? profileChangeLanguage,
      LoginPageTranslation? loginPage,
      VerifyPageTranslation? verifyPage,
      ForgotPasswordTranslation? forgotPassword,
      ResetPasswordTranslation? resetPassword,
      DashboardMenuTranslation? dashboardMenu,
      DashboardPageTranslation? dashboardPage});
}

/// @nodoc
class _$LanguageStateCopyWithImpl<$Res>
    implements $LanguageStateCopyWith<$Res> {
  _$LanguageStateCopyWithImpl(this._self, this._then);

  final LanguageState _self;
  final $Res Function(LanguageState) _then;

  /// Create a copy of LanguageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? suggestedLanguages = null,
    Object? allLanguages = null,
    Object? errorMessages = freezed,
    Object? status = null,
    Object? saveLanguageStatus = null,
    Object? selectedLanguage = freezed,
    Object? ceProfilePage = freezed,
    Object? initiateCEMapping = freezed,
    Object? initiateTemporaryCEMapping = freezed,
    Object? indexOfTemporaryMappedCE = freezed,
    Object? expiringTemporaryMappingAlert = freezed,
    Object? indexOfATM = freezed,
    Object? indexOfTickets = freezed,
    Object? leaderboard = freezed,
    Object? notifications = freezed,
    Object? profilePage = freezed,
    Object? myScoreCardNavigation = freezed,
    Object? profileNavigation = freezed,
    Object? profileChangeLanguage = freezed,
    Object? loginPage = freezed,
    Object? verifyPage = freezed,
    Object? forgotPassword = freezed,
    Object? resetPassword = freezed,
    Object? dashboardMenu = freezed,
    Object? dashboardPage = freezed,
  }) {
    return _then(_self.copyWith(
      suggestedLanguages: null == suggestedLanguages
          ? _self.suggestedLanguages
          : suggestedLanguages // ignore: cast_nullable_to_non_nullable
              as List<Language>,
      allLanguages: null == allLanguages
          ? _self.allLanguages
          : allLanguages // ignore: cast_nullable_to_non_nullable
              as List<Language>,
      errorMessages: freezed == errorMessages
          ? _self.errorMessages
          : errorMessages // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      saveLanguageStatus: null == saveLanguageStatus
          ? _self.saveLanguageStatus
          : saveLanguageStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      selectedLanguage: freezed == selectedLanguage
          ? _self.selectedLanguage
          : selectedLanguage // ignore: cast_nullable_to_non_nullable
              as Language?,
      ceProfilePage: freezed == ceProfilePage
          ? _self.ceProfilePage
          : ceProfilePage // ignore: cast_nullable_to_non_nullable
              as CEProfilePageTranslation?,
      initiateCEMapping: freezed == initiateCEMapping
          ? _self.initiateCEMapping
          : initiateCEMapping // ignore: cast_nullable_to_non_nullable
              as InitiateCEMappingTranslation?,
      initiateTemporaryCEMapping: freezed == initiateTemporaryCEMapping
          ? _self.initiateTemporaryCEMapping
          : initiateTemporaryCEMapping // ignore: cast_nullable_to_non_nullable
              as InitiateTemporaryCEMappingTranslation?,
      indexOfTemporaryMappedCE: freezed == indexOfTemporaryMappedCE
          ? _self.indexOfTemporaryMappedCE
          : indexOfTemporaryMappedCE // ignore: cast_nullable_to_non_nullable
              as IndexOfTemporaryMappedCETranslation?,
      expiringTemporaryMappingAlert: freezed == expiringTemporaryMappingAlert
          ? _self.expiringTemporaryMappingAlert
          : expiringTemporaryMappingAlert // ignore: cast_nullable_to_non_nullable
              as ExpiringTemporaryMappingAlertNotificationAdvanceTranslation?,
      indexOfATM: freezed == indexOfATM
          ? _self.indexOfATM
          : indexOfATM // ignore: cast_nullable_to_non_nullable
              as IndexOfATMTranslation?,
      indexOfTickets: freezed == indexOfTickets
          ? _self.indexOfTickets
          : indexOfTickets // ignore: cast_nullable_to_non_nullable
              as IndexOfTicketsTranslation?,
      leaderboard: freezed == leaderboard
          ? _self.leaderboard
          : leaderboard // ignore: cast_nullable_to_non_nullable
              as LeaderboardTranslation?,
      notifications: freezed == notifications
          ? _self.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as NotificationsTranslation?,
      profilePage: freezed == profilePage
          ? _self.profilePage
          : profilePage // ignore: cast_nullable_to_non_nullable
              as ProfilePageTranslation?,
      myScoreCardNavigation: freezed == myScoreCardNavigation
          ? _self.myScoreCardNavigation
          : myScoreCardNavigation // ignore: cast_nullable_to_non_nullable
              as MyScoreCardNavigationTranslation?,
      profileNavigation: freezed == profileNavigation
          ? _self.profileNavigation
          : profileNavigation // ignore: cast_nullable_to_non_nullable
              as ProfileNavigationTranslation?,
      profileChangeLanguage: freezed == profileChangeLanguage
          ? _self.profileChangeLanguage
          : profileChangeLanguage // ignore: cast_nullable_to_non_nullable
              as ProfileChangeLanguageTranslation?,
      loginPage: freezed == loginPage
          ? _self.loginPage
          : loginPage // ignore: cast_nullable_to_non_nullable
              as LoginPageTranslation?,
      verifyPage: freezed == verifyPage
          ? _self.verifyPage
          : verifyPage // ignore: cast_nullable_to_non_nullable
              as VerifyPageTranslation?,
      forgotPassword: freezed == forgotPassword
          ? _self.forgotPassword
          : forgotPassword // ignore: cast_nullable_to_non_nullable
              as ForgotPasswordTranslation?,
      resetPassword: freezed == resetPassword
          ? _self.resetPassword
          : resetPassword // ignore: cast_nullable_to_non_nullable
              as ResetPasswordTranslation?,
      dashboardMenu: freezed == dashboardMenu
          ? _self.dashboardMenu
          : dashboardMenu // ignore: cast_nullable_to_non_nullable
              as DashboardMenuTranslation?,
      dashboardPage: freezed == dashboardPage
          ? _self.dashboardPage
          : dashboardPage // ignore: cast_nullable_to_non_nullable
              as DashboardPageTranslation?,
    ));
  }
}

/// @nodoc

class _LanguageState implements LanguageState {
  const _LanguageState(
      {final List<Language> suggestedLanguages = const [],
      final List<Language> allLanguages = const [],
      this.errorMessages = null,
      this.status = BlocStatus.initial,
      this.saveLanguageStatus = BlocStatus.initial,
      this.selectedLanguage = null,
      this.ceProfilePage,
      this.initiateCEMapping,
      this.initiateTemporaryCEMapping,
      this.indexOfTemporaryMappedCE,
      this.expiringTemporaryMappingAlert,
      this.indexOfATM,
      this.indexOfTickets,
      this.leaderboard,
      this.notifications,
      this.profilePage,
      this.myScoreCardNavigation,
      this.profileNavigation,
      this.profileChangeLanguage,
      this.loginPage,
      this.verifyPage,
      this.forgotPassword,
      this.resetPassword,
      this.dashboardMenu,
      this.dashboardPage})
      : _suggestedLanguages = suggestedLanguages,
        _allLanguages = allLanguages;

  final List<Language> _suggestedLanguages;
  @override
  @JsonKey()
  List<Language> get suggestedLanguages {
    if (_suggestedLanguages is EqualUnmodifiableListView)
      return _suggestedLanguages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestedLanguages);
  }

  final List<Language> _allLanguages;
  @override
  @JsonKey()
  List<Language> get allLanguages {
    if (_allLanguages is EqualUnmodifiableListView) return _allLanguages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allLanguages);
  }

  @override
  @JsonKey()
  final String? errorMessages;
  @override
  @JsonKey()
  final BlocStatus status;
  @override
  @JsonKey()
  final BlocStatus saveLanguageStatus;
  @override
  @JsonKey()
  final Language? selectedLanguage;
// Translation Entities
// AvailabilityOfChannelExecutivesPageTranslation? availabilityOfChannelExecutivesPage,
// IndexOfCEsTranslation? indexOfCEs,
  @override
  final CEProfilePageTranslation? ceProfilePage;
  @override
  final InitiateCEMappingTranslation? initiateCEMapping;
  @override
  final InitiateTemporaryCEMappingTranslation? initiateTemporaryCEMapping;
  @override
  final IndexOfTemporaryMappedCETranslation? indexOfTemporaryMappedCE;
  @override
  final ExpiringTemporaryMappingAlertNotificationAdvanceTranslation?
      expiringTemporaryMappingAlert;
  @override
  final IndexOfATMTranslation? indexOfATM;
  @override
  final IndexOfTicketsTranslation? indexOfTickets;
// ReportTranslation? report,
  @override
  final LeaderboardTranslation? leaderboard;
// TeamLeaderboardTranslation? teamLeaderboard,
// MyScorecardTranslation? myScorecard,
  @override
  final NotificationsTranslation? notifications;
  @override
  final ProfilePageTranslation? profilePage;
// ChangePasswordTranslation? changePassword,
// ChangeLanguageTranslation? changeLanguage,
// HelpAndFAQTranslation? helpAndFAQ,
// PrivacyTTCTranslation? privacyTTC,
// LogOutTranslation? logOut,
  @override
  final MyScoreCardNavigationTranslation? myScoreCardNavigation;
  @override
  final ProfileNavigationTranslation? profileNavigation;
  @override
  final ProfileChangeLanguageTranslation? profileChangeLanguage;
  @override
  final LoginPageTranslation? loginPage;
  @override
  final VerifyPageTranslation? verifyPage;
  @override
  final ForgotPasswordTranslation? forgotPassword;
  @override
  final ResetPasswordTranslation? resetPassword;
  @override
  final DashboardMenuTranslation? dashboardMenu;
  @override
  final DashboardPageTranslation? dashboardPage;

  /// Create a copy of LanguageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LanguageStateCopyWith<_LanguageState> get copyWith =>
      __$LanguageStateCopyWithImpl<_LanguageState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LanguageState &&
            const DeepCollectionEquality()
                .equals(other._suggestedLanguages, _suggestedLanguages) &&
            const DeepCollectionEquality()
                .equals(other._allLanguages, _allLanguages) &&
            (identical(other.errorMessages, errorMessages) ||
                other.errorMessages == errorMessages) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.saveLanguageStatus, saveLanguageStatus) ||
                other.saveLanguageStatus == saveLanguageStatus) &&
            (identical(other.selectedLanguage, selectedLanguage) ||
                other.selectedLanguage == selectedLanguage) &&
            (identical(other.ceProfilePage, ceProfilePage) ||
                other.ceProfilePage == ceProfilePage) &&
            (identical(other.initiateCEMapping, initiateCEMapping) ||
                other.initiateCEMapping == initiateCEMapping) &&
            (identical(other.initiateTemporaryCEMapping, initiateTemporaryCEMapping) ||
                other.initiateTemporaryCEMapping ==
                    initiateTemporaryCEMapping) &&
            (identical(other.indexOfTemporaryMappedCE, indexOfTemporaryMappedCE) ||
                other.indexOfTemporaryMappedCE == indexOfTemporaryMappedCE) &&
            (identical(other.expiringTemporaryMappingAlert, expiringTemporaryMappingAlert) ||
                other.expiringTemporaryMappingAlert ==
                    expiringTemporaryMappingAlert) &&
            (identical(other.indexOfATM, indexOfATM) ||
                other.indexOfATM == indexOfATM) &&
            (identical(other.indexOfTickets, indexOfTickets) ||
                other.indexOfTickets == indexOfTickets) &&
            (identical(other.leaderboard, leaderboard) ||
                other.leaderboard == leaderboard) &&
            (identical(other.notifications, notifications) ||
                other.notifications == notifications) &&
            (identical(other.profilePage, profilePage) ||
                other.profilePage == profilePage) &&
            (identical(other.myScoreCardNavigation, myScoreCardNavigation) ||
                other.myScoreCardNavigation == myScoreCardNavigation) &&
            (identical(other.profileNavigation, profileNavigation) ||
                other.profileNavigation == profileNavigation) &&
            (identical(other.profileChangeLanguage, profileChangeLanguage) ||
                other.profileChangeLanguage == profileChangeLanguage) &&
            (identical(other.loginPage, loginPage) ||
                other.loginPage == loginPage) &&
            (identical(other.verifyPage, verifyPage) ||
                other.verifyPage == verifyPage) &&
            (identical(other.forgotPassword, forgotPassword) ||
                other.forgotPassword == forgotPassword) &&
            (identical(other.resetPassword, resetPassword) ||
                other.resetPassword == resetPassword) &&
            (identical(other.dashboardMenu, dashboardMenu) ||
                other.dashboardMenu == dashboardMenu) &&
            (identical(other.dashboardPage, dashboardPage) ||
                other.dashboardPage == dashboardPage));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(_suggestedLanguages),
        const DeepCollectionEquality().hash(_allLanguages),
        errorMessages,
        status,
        saveLanguageStatus,
        selectedLanguage,
        ceProfilePage,
        initiateCEMapping,
        initiateTemporaryCEMapping,
        indexOfTemporaryMappedCE,
        expiringTemporaryMappingAlert,
        indexOfATM,
        indexOfTickets,
        leaderboard,
        notifications,
        profilePage,
        myScoreCardNavigation,
        profileNavigation,
        profileChangeLanguage,
        loginPage,
        verifyPage,
        forgotPassword,
        resetPassword,
        dashboardMenu,
        dashboardPage
      ]);

  @override
  String toString() {
    return 'LanguageState(suggestedLanguages: $suggestedLanguages, allLanguages: $allLanguages, errorMessages: $errorMessages, status: $status, saveLanguageStatus: $saveLanguageStatus, selectedLanguage: $selectedLanguage, ceProfilePage: $ceProfilePage, initiateCEMapping: $initiateCEMapping, initiateTemporaryCEMapping: $initiateTemporaryCEMapping, indexOfTemporaryMappedCE: $indexOfTemporaryMappedCE, expiringTemporaryMappingAlert: $expiringTemporaryMappingAlert, indexOfATM: $indexOfATM, indexOfTickets: $indexOfTickets, leaderboard: $leaderboard, notifications: $notifications, profilePage: $profilePage, myScoreCardNavigation: $myScoreCardNavigation, profileNavigation: $profileNavigation, profileChangeLanguage: $profileChangeLanguage, loginPage: $loginPage, verifyPage: $verifyPage, forgotPassword: $forgotPassword, resetPassword: $resetPassword, dashboardMenu: $dashboardMenu, dashboardPage: $dashboardPage)';
  }
}

/// @nodoc
abstract mixin class _$LanguageStateCopyWith<$Res>
    implements $LanguageStateCopyWith<$Res> {
  factory _$LanguageStateCopyWith(
          _LanguageState value, $Res Function(_LanguageState) _then) =
      __$LanguageStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Language> suggestedLanguages,
      List<Language> allLanguages,
      String? errorMessages,
      BlocStatus status,
      BlocStatus saveLanguageStatus,
      Language? selectedLanguage,
      CEProfilePageTranslation? ceProfilePage,
      InitiateCEMappingTranslation? initiateCEMapping,
      InitiateTemporaryCEMappingTranslation? initiateTemporaryCEMapping,
      IndexOfTemporaryMappedCETranslation? indexOfTemporaryMappedCE,
      ExpiringTemporaryMappingAlertNotificationAdvanceTranslation?
          expiringTemporaryMappingAlert,
      IndexOfATMTranslation? indexOfATM,
      IndexOfTicketsTranslation? indexOfTickets,
      LeaderboardTranslation? leaderboard,
      NotificationsTranslation? notifications,
      ProfilePageTranslation? profilePage,
      MyScoreCardNavigationTranslation? myScoreCardNavigation,
      ProfileNavigationTranslation? profileNavigation,
      ProfileChangeLanguageTranslation? profileChangeLanguage,
      LoginPageTranslation? loginPage,
      VerifyPageTranslation? verifyPage,
      ForgotPasswordTranslation? forgotPassword,
      ResetPasswordTranslation? resetPassword,
      DashboardMenuTranslation? dashboardMenu,
      DashboardPageTranslation? dashboardPage});
}

/// @nodoc
class __$LanguageStateCopyWithImpl<$Res>
    implements _$LanguageStateCopyWith<$Res> {
  __$LanguageStateCopyWithImpl(this._self, this._then);

  final _LanguageState _self;
  final $Res Function(_LanguageState) _then;

  /// Create a copy of LanguageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? suggestedLanguages = null,
    Object? allLanguages = null,
    Object? errorMessages = freezed,
    Object? status = null,
    Object? saveLanguageStatus = null,
    Object? selectedLanguage = freezed,
    Object? ceProfilePage = freezed,
    Object? initiateCEMapping = freezed,
    Object? initiateTemporaryCEMapping = freezed,
    Object? indexOfTemporaryMappedCE = freezed,
    Object? expiringTemporaryMappingAlert = freezed,
    Object? indexOfATM = freezed,
    Object? indexOfTickets = freezed,
    Object? leaderboard = freezed,
    Object? notifications = freezed,
    Object? profilePage = freezed,
    Object? myScoreCardNavigation = freezed,
    Object? profileNavigation = freezed,
    Object? profileChangeLanguage = freezed,
    Object? loginPage = freezed,
    Object? verifyPage = freezed,
    Object? forgotPassword = freezed,
    Object? resetPassword = freezed,
    Object? dashboardMenu = freezed,
    Object? dashboardPage = freezed,
  }) {
    return _then(_LanguageState(
      suggestedLanguages: null == suggestedLanguages
          ? _self._suggestedLanguages
          : suggestedLanguages // ignore: cast_nullable_to_non_nullable
              as List<Language>,
      allLanguages: null == allLanguages
          ? _self._allLanguages
          : allLanguages // ignore: cast_nullable_to_non_nullable
              as List<Language>,
      errorMessages: freezed == errorMessages
          ? _self.errorMessages
          : errorMessages // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      saveLanguageStatus: null == saveLanguageStatus
          ? _self.saveLanguageStatus
          : saveLanguageStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      selectedLanguage: freezed == selectedLanguage
          ? _self.selectedLanguage
          : selectedLanguage // ignore: cast_nullable_to_non_nullable
              as Language?,
      ceProfilePage: freezed == ceProfilePage
          ? _self.ceProfilePage
          : ceProfilePage // ignore: cast_nullable_to_non_nullable
              as CEProfilePageTranslation?,
      initiateCEMapping: freezed == initiateCEMapping
          ? _self.initiateCEMapping
          : initiateCEMapping // ignore: cast_nullable_to_non_nullable
              as InitiateCEMappingTranslation?,
      initiateTemporaryCEMapping: freezed == initiateTemporaryCEMapping
          ? _self.initiateTemporaryCEMapping
          : initiateTemporaryCEMapping // ignore: cast_nullable_to_non_nullable
              as InitiateTemporaryCEMappingTranslation?,
      indexOfTemporaryMappedCE: freezed == indexOfTemporaryMappedCE
          ? _self.indexOfTemporaryMappedCE
          : indexOfTemporaryMappedCE // ignore: cast_nullable_to_non_nullable
              as IndexOfTemporaryMappedCETranslation?,
      expiringTemporaryMappingAlert: freezed == expiringTemporaryMappingAlert
          ? _self.expiringTemporaryMappingAlert
          : expiringTemporaryMappingAlert // ignore: cast_nullable_to_non_nullable
              as ExpiringTemporaryMappingAlertNotificationAdvanceTranslation?,
      indexOfATM: freezed == indexOfATM
          ? _self.indexOfATM
          : indexOfATM // ignore: cast_nullable_to_non_nullable
              as IndexOfATMTranslation?,
      indexOfTickets: freezed == indexOfTickets
          ? _self.indexOfTickets
          : indexOfTickets // ignore: cast_nullable_to_non_nullable
              as IndexOfTicketsTranslation?,
      leaderboard: freezed == leaderboard
          ? _self.leaderboard
          : leaderboard // ignore: cast_nullable_to_non_nullable
              as LeaderboardTranslation?,
      notifications: freezed == notifications
          ? _self.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as NotificationsTranslation?,
      profilePage: freezed == profilePage
          ? _self.profilePage
          : profilePage // ignore: cast_nullable_to_non_nullable
              as ProfilePageTranslation?,
      myScoreCardNavigation: freezed == myScoreCardNavigation
          ? _self.myScoreCardNavigation
          : myScoreCardNavigation // ignore: cast_nullable_to_non_nullable
              as MyScoreCardNavigationTranslation?,
      profileNavigation: freezed == profileNavigation
          ? _self.profileNavigation
          : profileNavigation // ignore: cast_nullable_to_non_nullable
              as ProfileNavigationTranslation?,
      profileChangeLanguage: freezed == profileChangeLanguage
          ? _self.profileChangeLanguage
          : profileChangeLanguage // ignore: cast_nullable_to_non_nullable
              as ProfileChangeLanguageTranslation?,
      loginPage: freezed == loginPage
          ? _self.loginPage
          : loginPage // ignore: cast_nullable_to_non_nullable
              as LoginPageTranslation?,
      verifyPage: freezed == verifyPage
          ? _self.verifyPage
          : verifyPage // ignore: cast_nullable_to_non_nullable
              as VerifyPageTranslation?,
      forgotPassword: freezed == forgotPassword
          ? _self.forgotPassword
          : forgotPassword // ignore: cast_nullable_to_non_nullable
              as ForgotPasswordTranslation?,
      resetPassword: freezed == resetPassword
          ? _self.resetPassword
          : resetPassword // ignore: cast_nullable_to_non_nullable
              as ResetPasswordTranslation?,
      dashboardMenu: freezed == dashboardMenu
          ? _self.dashboardMenu
          : dashboardMenu // ignore: cast_nullable_to_non_nullable
              as DashboardMenuTranslation?,
      dashboardPage: freezed == dashboardPage
          ? _self.dashboardPage
          : dashboardPage // ignore: cast_nullable_to_non_nullable
              as DashboardPageTranslation?,
    ));
  }
}

// dart format on
