// To parse this JSON data, do
//
//     final profileScreenLtResponse = profileScreenLtResponseFromJson(jsonString);

import 'dart:convert';

ProfileScreenLtResponse profileScreenLtResponseFromJson(dynamic str) =>
    ProfileScreenLtResponse.fromJson(str);

String profileScreenLtResponseToJson(ProfileScreenLtResponse data) =>
    json.encode(data.toJson());

class ProfileScreenLtResponse {
  String? profileListOfAtm;
  String? profileEnterNewPassword;
  String? profileNotificationAll;
  String? profilePopular;
  String? profileEnterConfirmNewPassword;
  String? profileNotification;
  String? profileEnterOldPassword;
  String? profileNewPassword;
  String? profileMyProfileSetLanguage;
  String? profileChangePassword;
  String? profilePrivacyTnc;
  String? profileRankDetails;
  String? profileNoOfAtmAssigned;
  String? profileYourChosenLanguageForCommunicationHasBeenSetAs;
  String? profileChooseAnotherLanguage;
  String? profileLanguage;
  String? profileSetLanguages;
  String? profileHelpFaq;
  String? profileIfYouWishToModifyTheLanguageLaterOnSimplyGoTo;
  String? profileGeneral;
  String? profileDesignation;
  String? profileOldPassword;
  String? profileNotificationAnnouncements;
  String? profileMyProfile;
  String? profileLogout;
  String? profilePreferences;
  String? profileNotificationTickets;
  String? profileLanguagesChange;


  ProfileScreenLtResponse({
    this.profileListOfAtm,
    this.profileEnterNewPassword,
    this.profileNotificationAll,
    this.profilePopular,
    this.profileEnterConfirmNewPassword,
    this.profileNotification,
    this.profileEnterOldPassword,
    this.profileNewPassword,
    this.profileMyProfileSetLanguage,
    this.profileChangePassword,
    this.profilePrivacyTnc,
    this.profileRankDetails,
    this.profileNoOfAtmAssigned,
    this.profileYourChosenLanguageForCommunicationHasBeenSetAs,
    this.profileChooseAnotherLanguage,
    this.profileLanguage,
    this.profileSetLanguages,
    this.profileHelpFaq,
    this.profileIfYouWishToModifyTheLanguageLaterOnSimplyGoTo,
    this.profileGeneral,
    this.profileDesignation,
    this.profileOldPassword,
    this.profileNotificationAnnouncements,
    this.profileMyProfile,
    this.profileLogout,
    this.profilePreferences,
    this.profileNotificationTickets,
    this.profileLanguagesChange
  });

  factory ProfileScreenLtResponse.fromJson(Map<String, dynamic> json) =>
      ProfileScreenLtResponse(
        // profileChangePassword: json["profile.change-password"],
        // profilePrivacyTnc: json["profile.privacy-tnc"],
        // profileRankDetails: json["profile.rank-details"],
        // profileHelpFaq: json["profile.help-faq"],
        // profileDesignation: json["profile.designation"],
        // profileGeneral: json["profile.general"],
        // profileNoOfAtmAssigned: json["profile.no-of-atm-assigned"],
        // profileListOfAtm: json["profile.list-of-atm"],
        // profileNotification: json["profile.notification"],
        // profileMyProfile: json["profile.my-profile"],
        // profilePreferences: json["profile.preferences"],
        // profileLogout: json["profile.logout"],
          profileListOfAtm : json['profile.list-of-atm'],
          profileEnterNewPassword : json['profile.enter-new-password'],
          profileNotificationAll : json['profile.notification.all'],
          profilePopular : json['profile.popular'],
          profileEnterConfirmNewPassword : json['profile.enter-confirm-new-password'],
          profileNotification : json['profile.notification'],
          profileEnterOldPassword : json['profile.enter-old-password'],
          profileNewPassword : json['profile.new-password'],
          profileMyProfileSetLanguage : json['profile.MyProfile/SetLanguage'],
          profileChangePassword : json['profile.change-password'],
          profilePrivacyTnc : json['profile.privacy-tnc'],
          profileRankDetails : json['profile.rank-details'],
          profileNoOfAtmAssigned : json['profile.no-of-atm-assigned'],
      profileYourChosenLanguageForCommunicationHasBeenSetAs :
      json['profile.Your-chosen-language-for-communication-has-been-set-as'],
      profileChooseAnotherLanguage : json['profile.Choose-Another-Language'],
      profileLanguage : json['profile.Language'],
      profileSetLanguages : json['profile.set-languages'],
      profileHelpFaq : json['profile.help-faq'],
      profileIfYouWishToModifyTheLanguageLaterOnSimplyGoTo : json[
      'profile.If-you-wish-to-modify-the-language-later-on-simply-go-to'],
      profileGeneral : json['profile.general'],
      profileDesignation : json['profile.designation'],
      profileOldPassword : json['profile.old-password'],
      profileNotificationAnnouncements :
      json['profile.notification.announcements'],
      profileMyProfile : json['profile.my-profile'],
      profileLogout : json['profile.logout'],
      profilePreferences : json['profile.preferences'],
      profileNotificationTickets : json['profile.notification.tickets'],
      profileLanguagesChange : json['profile.Languages-change'],
      );

  Map<String, dynamic> toJson() => {
  'profile.list-of-atm' : this.profileListOfAtm,
  'profile.enter-new-password' : this.profileEnterNewPassword,
 'profile.notification.all' : this.profileNotificationAll,
  'profile.popular' : this.profilePopular,
'profile.enter-confirm-new-password' :
  this.profileEnterConfirmNewPassword,
'profile.notification' : this.profileNotification,
  'profile.enter-old-password' : this.profileEnterOldPassword,
  'profile.new-password' : this.profileNewPassword,
'profile.MyProfile/SetLanguage': this.profileMyProfileSetLanguage,
'profile.change-password' : this.profileChangePassword,
  'profile.privacy-tnc' : this.profilePrivacyTnc,
'profile.rank-details' : this.profileRankDetails,
'profile.no-of-atm-assigned' : this.profileNoOfAtmAssigned,
'profile.Your-chosen-language-for-communication-has-been-set-as' :
  this.profileYourChosenLanguageForCommunicationHasBeenSetAs,
  'profile.Choose-Another-Language' : this.profileChooseAnotherLanguage,
'profile.Language' : this.profileLanguage,
  'profile.set-languages' : this.profileSetLanguages,
  'profile.help-faq' : this.profileHelpFaq,
  'profile.If-you-wish-to-modify-the-language-later-on-simply-go-to' :
  this.profileIfYouWishToModifyTheLanguageLaterOnSimplyGoTo,
'profile.general' : this.profileGeneral,
  'profile.designation' : this.profileDesignation,
  'profile.old-password' : this.profileOldPassword,
 'profile.notification.announcements' :
  this.profileNotificationAnnouncements,
'profile.my-profile' : this.profileMyProfile,
 'profile.logout' : this.profileLogout,
  'profile.preferences' : this.profilePreferences,
  'profile.notification.tickets' : this.profileNotificationTickets,
'profile.Languages-change' : this.profileLanguagesChange,

};
}
