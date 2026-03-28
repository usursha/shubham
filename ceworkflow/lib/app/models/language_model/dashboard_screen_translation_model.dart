// To parse this JSON data, do
//
//     final dashboardScreenLtResponse = dashboardScreenLtResponseFromJson(jsonString);

import 'dart:convert';

DashboardScreenLtResponse dashboardScreenLtResponseFromJson(dynamic str) =>
    DashboardScreenLtResponse.fromJson(str);

String dashboardScreenLtResponseToJson(DashboardScreenLtResponse data) =>
    json.encode(data.toJson());

class DashboardScreenLtResponse {
  String? dashboardClear;
  String? dashboardAddress;
  String? dashboardYesNo;
  String? dashboardAtmIndentDetailsCash2000;
  String? dashboardNeedHelp;
  String? dashboardVendor;
  String? dashboardCashIndentListAtmCode;
  String? dashboardAtmHistory;
  String? dashboardTotal;
  String? dashboardInternal;
  String? dashboardRemark;
  String? dashboardCashIndentListIndentTotal;
  String? dashboardSubmit;
  String? dashboardWorkMode;
  String? dashboardAtmDetails;
  String? dashboardSelectAtmId;
  String? dashboardCustomerRemark;
  String? dashboardCashIndentListCashIndent;
  String? dashboardAllRemarks;
  String? dashboardAssignedAtmsFilter;
  String? dashboardCommunications;
  String? dashboardAtmIndentDetailsAtmCode;
  String? dashboardTaskSummary;
  String? dashboardAtmId;
  String? dashboardLatestETA;
  String? dashboardMachines;
  String? dashboardSubCallType;
  String? dashboardFromLastMonth;
  String? dashboardSiteVisitListStartDate;
  String? dashboardAssignedAtmsAtmInformation;
  String? dashboardDate;
  String? dashboardIssue;
  String? dashboardCra;
  String? dashboardCashIndentList;
  String? dashboardSiteName;
  String? dashboardSiteVisitListVisitType;
  String? dashboardOthers;
  String? dashboardTicketNumber;
  String? dashboardProvideEtaForAboveResolution;
  String? dashboardRemarkHistory;
  String? dashboardVendorMatrix;
  String? dashboardTransaction;
  String? dashboardVendorDetails;
  String? dashboardSiteVisit;
  String? dashboardAtmIndentDetailsCashFillDate;
  String? dashboardUpload;
  String? dashboardHpyMatrix;
  String? dashboardMtdUptime;
  String? dashboardDownCall;
  String? dashboardStartTime;
  String? dashboardEta;
  String? dashboardAtmIndentDetailsIndentTotal;
  String? dashboardTicketSummary;
  String? dashboardAssignedAtm;
  String? dashboardShowResults;
  String? dashboardAtmIndentDetailsCash100;
  String? dashboardAssignedAtmsLocation;
  String? dashboardWillYouBeTravellingToThisSite;
  String? dashboardUpdateTicket;
  String? dashboardSiteVisitListSiteVisitList;
  String? dashboardUpdated;
  String? dashboardAtmIndentDetailsAccount;
  String? dashboardAssignedAtmGrade;
  String? dashboardAtmIndentDetails;
  String? dashboardAssignedAtmUptimeTrend;
  String? dashboardAtmIndentDetailsCash500;
  String? dashboardSelectCustomerRemark;
  String? dashboardSiteVisitList;
  String? dashboardAreYouAtThisSite;
  String? dashboardCashIndentListCashIndentDetails;
  String? dashboardRemarks;
  String? dashboardAtmNo;
  String? dashboardTimeOut;
  String? dashboardEnterRemarkHere;
  String? dashboardCashIndentListCashFillDate;
  String? dashboardStartTravel;
  String? dashboardTarvelDuration;
  String? dashboardSiteVisitListSiteDesc;
  String? dashboardNoteSwipeTheTicketToPerformAnAction;
  String? dashboardExpectedTat;
  String? dashboardUpdate;
  String? dashboardProvideEtaForSiteVisit;
  String? dashboardSupervisory;
  String? dashboardTicketDetails;
  String? dashboardCash;
  String? dashboardAssignedAtmBank;
  String? dashboardSiteVisitListEndDate;
  String? dashboardAssignedAtmTransactionTrend;
  String? dashboardAtmIndentDetailsCash200;
  String? dashboardError;
  String? dashboardLastVisited;
  String? dashboardNumberOfAssignedMachines;
  String? dashboardStarted;
  String? dashboardProblem;
  String? dashboardYourModeOfTravel;
  String? dashboardCashIndentListAccount;
  String? dashboardHardware;
  String? dashboardSiteVisitListSiteCode;
  String? dashboardBikeBusRainCabAuto;
  String? dashboardTargetMtd;
  String? dashboardAssignedAtmMtdTxnPerformance;
  String? dashboardTime;
  String? dashboardUser;
  String? dashboardAssignedAtmsAll;
  String? dashboardNotStarted;
  String? dashboardStartConversationWithOutAgent;
  String? dashboardUploadedDocuments;
  String? dashboardSelectOwner;
  String? dashboardSelectSubCallType;
  String? dashboardViewMore;
  String? dashboardLastUpdateAt;
  String? dashboardOwner;
  String? dashboardCreatedDate;
  String? dashboardLanguage;
  String? dashboardChooseAnotherLanguage;
  String? dashboardYourChosenLanguageForCommunicationHasBeenSetAs;
  String?
      dashboardIfYouWishToModifyTheLanguageLaterOnSimplyGoToMyProfileSetLanguage;

  DashboardScreenLtResponse({
    this.dashboardClear,
    this.dashboardAddress,
    this.dashboardYesNo,
    this.dashboardAtmIndentDetailsCash2000,
    this.dashboardNeedHelp,
    this.dashboardVendor,
    this.dashboardCashIndentListAtmCode,
    this.dashboardAtmHistory,
    this.dashboardTotal,
    this.dashboardInternal,
    this.dashboardRemark,
    this.dashboardCashIndentListIndentTotal,
    this.dashboardSubmit,
    this.dashboardWorkMode,
    this.dashboardAtmDetails,
    this.dashboardSelectAtmId,
    this.dashboardCustomerRemark,
    this.dashboardCashIndentListCashIndent,
    this.dashboardAllRemarks,
    this.dashboardAssignedAtmsFilter,
    this.dashboardCommunications,
    this.dashboardAtmIndentDetailsAtmCode,
    this.dashboardTaskSummary,
    this.dashboardAtmId,
    this.dashboardLatestETA,
    this.dashboardMachines,
    this.dashboardSubCallType,
    this.dashboardFromLastMonth,
    this.dashboardSiteVisitListStartDate,
    this.dashboardAssignedAtmsAtmInformation,
    this.dashboardDate,
    this.dashboardIssue,
    this.dashboardCra,
    this.dashboardCashIndentList,
    this.dashboardSiteName,
    this.dashboardSiteVisitListVisitType,
    this.dashboardOthers,
    this.dashboardTicketNumber,
    this.dashboardProvideEtaForAboveResolution,
    this.dashboardRemarkHistory,
    this.dashboardVendorMatrix,
    this.dashboardTransaction,
    this.dashboardVendorDetails,
    this.dashboardSiteVisit,
    this.dashboardAtmIndentDetailsCashFillDate,
    this.dashboardUpload,
    this.dashboardHpyMatrix,
    this.dashboardMtdUptime,
    this.dashboardDownCall,
    this.dashboardStartTime,
    this.dashboardEta,
    this.dashboardAtmIndentDetailsIndentTotal,
    this.dashboardTicketSummary,
    this.dashboardAssignedAtm,
    this.dashboardShowResults,
    this.dashboardAtmIndentDetailsCash100,
    this.dashboardAssignedAtmsLocation,
    this.dashboardWillYouBeTravellingToThisSite,
    this.dashboardUpdateTicket,
    this.dashboardSiteVisitListSiteVisitList,
    this.dashboardUpdated,
    this.dashboardAtmIndentDetailsAccount,
    this.dashboardAssignedAtmGrade,
    this.dashboardAtmIndentDetails,
    this.dashboardAssignedAtmUptimeTrend,
    this.dashboardAtmIndentDetailsCash500,
    this.dashboardSelectCustomerRemark,
    this.dashboardSiteVisitList,
    this.dashboardAreYouAtThisSite,
    this.dashboardCashIndentListCashIndentDetails,
    this.dashboardRemarks,
    this.dashboardAtmNo,
    this.dashboardTimeOut,
    this.dashboardEnterRemarkHere,
    this.dashboardCashIndentListCashFillDate,
    this.dashboardStartTravel,
    this.dashboardTarvelDuration,
    this.dashboardSiteVisitListSiteDesc,
    this.dashboardNoteSwipeTheTicketToPerformAnAction,
    this.dashboardExpectedTat,
    this.dashboardUpdate,
    this.dashboardProvideEtaForSiteVisit,
    this.dashboardSupervisory,
    this.dashboardTicketDetails,
    this.dashboardCash,
    this.dashboardAssignedAtmBank,
    this.dashboardSiteVisitListEndDate,
    this.dashboardAssignedAtmTransactionTrend,
    this.dashboardAtmIndentDetailsCash200,
    this.dashboardError,
    this.dashboardLastVisited,
    this.dashboardNumberOfAssignedMachines,
    this.dashboardStarted,
    this.dashboardProblem,
    this.dashboardYourModeOfTravel,
    this.dashboardCashIndentListAccount,
    this.dashboardHardware,
    this.dashboardSiteVisitListSiteCode,
    this.dashboardBikeBusRainCabAuto,
    this.dashboardTargetMtd,
    this.dashboardAssignedAtmMtdTxnPerformance,
    this.dashboardTime,
    this.dashboardUser,
    this.dashboardAssignedAtmsAll,
    this.dashboardNotStarted,
    this.dashboardStartConversationWithOutAgent,
    this.dashboardUploadedDocuments,
    this.dashboardSelectOwner,
    this.dashboardSelectSubCallType,
    this.dashboardViewMore,
    this.dashboardLastUpdateAt,
    this.dashboardOwner,
    this.dashboardCreatedDate,
    this.dashboardLanguage,
    this.dashboardYourChosenLanguageForCommunicationHasBeenSetAs,
    this.dashboardIfYouWishToModifyTheLanguageLaterOnSimplyGoToMyProfileSetLanguage,
    this.dashboardChooseAnotherLanguage,
  });

  factory DashboardScreenLtResponse.fromJson(Map<String, dynamic> json) =>
      DashboardScreenLtResponse(
        dashboardClear: json["dashboard.clear"],
        dashboardAddress: json["dashboard.address"],
        dashboardYesNo: json["dashboard.yes-no"],
        dashboardAtmIndentDetailsCash2000:
            json["dashboard.atmIndentDetails.cash-2000"],
        dashboardNeedHelp: json["dashboard.need-help"],
        dashboardVendor: json["dashboard.vendor"],
        dashboardCashIndentListAtmCode:
            json["dashboard.CashIndentList.atm-code"],
        dashboardAtmHistory: json["dashboard.atm-history"],
        dashboardTotal: json["dashboard.total"],
        dashboardInternal: json["dashboard.internal"],
        dashboardRemark: json["dashboard.remark"],
        dashboardCashIndentListIndentTotal:
            json["dashboard.CashIndentList.indent-total"],
        dashboardSubmit: json["dashboard.submit"],
        dashboardWorkMode: json["dashboard.work-mode"],
        dashboardAtmDetails: json["dashboard.atm-details"],
        dashboardSelectAtmId: json["dashboard.select-atm-id"],
        dashboardCustomerRemark: json["dashboard.customer-remark"],
        dashboardCashIndentListCashIndent:
            json["dashboard.CashIndentList.cash-indent"],
        dashboardAllRemarks: json["dashboard.all-remarks"],
        dashboardAssignedAtmsFilter: json["dashboard.assigned-atms.filter"],
        dashboardCommunications: json["dashboard.communications"],
        dashboardAtmIndentDetailsAtmCode:
            json["dashboard.atmIndentDetails.atm-code"],
        dashboardTaskSummary: json["dashboard.task-summary"],
        dashboardAtmId: json["dashboard.atm-id"],
        dashboardLatestETA: json["dashboard.latest-eta"],
        dashboardMachines: json["dashboard.machines"],
        dashboardSubCallType: json["dashboard.sub-call-type"],
        dashboardFromLastMonth: json["dashboard.from-last-month"],
        dashboardSiteVisitListStartDate:
            json["dashboard.siteVisitList.start-date"],
        dashboardAssignedAtmsAtmInformation:
            json["dashboard.assigned-atms.atm-information"],
        dashboardDate: json["dashboard.date"],
        dashboardIssue: json["dashboard.issue"],
        dashboardCra: json["dashboard.cra"],
        dashboardCashIndentList: json["dashboard.CashIndentList"],
        dashboardSiteName: json["dashboard.site-name"],
        dashboardSiteVisitListVisitType:
            json["dashboard.siteVisitList.visit-type"],
        dashboardOthers: json["dashboard.others"],
        dashboardTicketNumber: json["dashboard.ticket-number"],
        dashboardProvideEtaForAboveResolution:
            json["dashboard.provide-eta-for-above-resolution"],
        dashboardRemarkHistory: json["dashboard.remark-history"],
        dashboardVendorMatrix: json["dashboard.vendor-matrix"],
        dashboardTransaction: json["dashboard.transaction"],
        dashboardVendorDetails: json["dashboard.vendor-details"],
        dashboardSiteVisit: json["dashboard.site-visit"],
        dashboardAtmIndentDetailsCashFillDate:
            json["dashboard.atmIndentDetails.cash-fill-date"],
        dashboardUpload: json["dashboard.upload"],
        dashboardHpyMatrix: json["dashboard.hpy-matrix"],
        dashboardMtdUptime: json["dashboard.mtd-uptime"],
        dashboardDownCall: json["dashboard.down-call"],
        dashboardStartTime: json["dashboard.start-time"],
        dashboardEta: json["dashboard.ETA"],
        dashboardAtmIndentDetailsIndentTotal:
            json["dashboard.atmIndentDetails.indent-total"],
        dashboardTicketSummary: json["dashboard.ticket-summary"],
        dashboardAssignedAtm: json["dashboard.assigned-atm"],
        dashboardShowResults: json["dashboard.show-results"],
        dashboardAtmIndentDetailsCash100:
            json["dashboard.atmIndentDetails.cash-100"],
        dashboardAssignedAtmsLocation: json["dashboard.assigned-atms.location"],
        dashboardWillYouBeTravellingToThisSite:
            json["dashboard.will-you-be-travelling-to-this-site"],
        dashboardUpdateTicket: json["dashboard.update-ticket"],
        dashboardSiteVisitListSiteVisitList:
            json["dashboard.siteVisitList.site-visit-list"],
        dashboardUpdated: json["dashboard.updated"],
        dashboardAtmIndentDetailsAccount:
            json["dashboard.atmIndentDetails.account"],
        dashboardAssignedAtmGrade: json["dashboard.assigned-atm.grade"],
        dashboardAtmIndentDetails: json["dashboard.atmIndentDetails"],
        dashboardAssignedAtmUptimeTrend:
            json["dashboard.assigned-atm.uptime-trend"],
        dashboardAtmIndentDetailsCash500:
            json["dashboard.atmIndentDetails.cash-500"],
        dashboardSelectCustomerRemark: json["dashboard.select-customer-remark"],
        dashboardSiteVisitList: json["dashboard.siteVisitList"],
        dashboardAreYouAtThisSite: json["dashboard.are-you-at-this-site"],
        dashboardCashIndentListCashIndentDetails:
            json["dashboard.CashIndentList.cash-indent-Details"],
        dashboardRemarks: json["dashboard.remarks"],
        dashboardAtmNo: json["dashboard.atm-no"],
        dashboardTimeOut: json["dashboard.time-out"],
        dashboardEnterRemarkHere: json["dashboard.enter-remark-here"],
        dashboardCashIndentListCashFillDate:
            json["dashboard.CashIndentList.cash-fill-date"],
        dashboardStartTravel: json["dashboard.start-travel"],
        dashboardTarvelDuration: json["dashboard.tarvel-duration"],
        dashboardSiteVisitListSiteDesc:
            json["dashboard.siteVisitList.site-desc"],
        dashboardNoteSwipeTheTicketToPerformAnAction:
            json["dashboard.note-Swipe-the-ticket-to-perform-an-action"],
        dashboardExpectedTat: json["dashboard.expected-tat"],
        dashboardUpdate: json["dashboard.update"],
        dashboardProvideEtaForSiteVisit:
            json["dashboard.Provide-ETA-for-site-visit"],
        dashboardSupervisory: json["dashboard.supervisory"],
        dashboardTicketDetails: json["dashboard.ticket-details"],
        dashboardCash: json["dashboard.cash"],
        dashboardAssignedAtmBank: json["dashboard.assigned-atm.bank"],
        dashboardSiteVisitListEndDate: json["dashboard.siteVisitList.end-date"],
        dashboardAssignedAtmTransactionTrend:
            json["dashboard.assigned-atm.transaction-trend"],
        dashboardAtmIndentDetailsCash200:
            json["dashboard.atmIndentDetails.cash-200"],
        dashboardError: json["dashboard.error"],
        dashboardLastVisited: json["dashboard.last-visited"],
        dashboardNumberOfAssignedMachines:
            json["dashboard.number-of-assigned-machines"],
        dashboardStarted: json["dashboard.started"],
        dashboardProblem: json["dashboard.problem"],
        dashboardYourModeOfTravel: json["dashboard.your-mode-of-travel"],
        dashboardCashIndentListAccount:
            json["dashboard.CashIndentList.account"],
        dashboardHardware: json["dashboard.hardware"],
        dashboardSiteVisitListSiteCode:
            json["dashboard.siteVisitList.site-code"],
        dashboardBikeBusRainCabAuto: json["dashboard.bike-bus-rain-cab-auto"],
        dashboardTargetMtd: json["dashboard.target-mtd"],
        dashboardAssignedAtmMtdTxnPerformance:
            json["dashboard.assigned-atm.mtd-txn-performance"],
        dashboardTime: json["dashboard.time"],
        dashboardUser: json["dashboard.user"],
        dashboardAssignedAtmsAll: json["dashboard.assigned-atms.All"],
        dashboardNotStarted: json["dashboard.not-started"],
        dashboardStartConversationWithOutAgent:
            json["dashboard.start-conversation-with-out-agent"],
        dashboardUploadedDocuments: json["dashboard.uploaded-documents"],
        dashboardSelectOwner: json["dashboard.select-owner"],
        dashboardSelectSubCallType:
            json["dashboard.select-sub-call-type"] ?? "",
        dashboardViewMore: json["dashboard.view-more"],
        dashboardLastUpdateAt: json["dashboard.last-update-at"],
        dashboardOwner: json["dashboard.owner"],
        dashboardCreatedDate: json["dashboard.created-Date"],
        dashboardLanguage: json['dashboard.Language'],
        dashboardYourChosenLanguageForCommunicationHasBeenSetAs: json[
            'dashboard.Your-chosen-language-for-communication-has-been-set-as'],
        dashboardChooseAnotherLanguage:
            json['dashboard.Choose-Another-Language'],
        dashboardIfYouWishToModifyTheLanguageLaterOnSimplyGoToMyProfileSetLanguage:
            json[
                'dashboard.If-you-wish-to-modify-the-language-later-on-simply-go-to-MyProfile/SetLanguage'],
      );

  Map<String, dynamic> toJson() => {
        "dashboard.clear": dashboardClear,
        "dashboard.address": dashboardAddress,
        "dashboard.yes-no": dashboardYesNo,
        "dashboard.atmIndentDetails.cash-2000":
            dashboardAtmIndentDetailsCash2000,
        "dashboard.need-help": dashboardNeedHelp,
        "dashboard.vendor": dashboardVendor,
        "dashboard.CashIndentList.atm-code": dashboardCashIndentListAtmCode,
        "dashboard.atm-history": dashboardAtmHistory,
        "dashboard.total": dashboardTotal,
        "dashboard.internal": dashboardInternal,
        "dashboard.remark": dashboardRemark,
        "dashboard.CashIndentList.indent-total":
            dashboardCashIndentListIndentTotal,
        "dashboard.submit": dashboardSubmit,
        "dashboard.work-mode": dashboardWorkMode,
        "dashboard.atm-details": dashboardAtmDetails,
        "dashboard.select-atm-id": dashboardSelectAtmId,
        "dashboard.customer-remark": dashboardCustomerRemark,
        "dashboard.CashIndentList.cash-indent":
            dashboardCashIndentListCashIndent,
        "dashboard.all-remarks": dashboardAllRemarks,
        "dashboard.assigned-atms.filter": dashboardAssignedAtmsFilter,
        "dashboard.communications": dashboardCommunications,
        "dashboard.atmIndentDetails.atm-code": dashboardAtmIndentDetailsAtmCode,
        "dashboard.task-summary": dashboardTaskSummary,
        "dashboard.atm-id": dashboardAtmId,
        "dashboard.latest-eta": dashboardLatestETA,
        "dashboard.machines": dashboardMachines,
        "dashboard.from-last-month": dashboardFromLastMonth,
        "dashboard.siteVisitList.start-date": dashboardSiteVisitListStartDate,
        "dashboard.assigned-atms.atm-information": dashboardAssignedAtmsAtmInformation,
        "dashboard.date": dashboardDate,
        "dashboard.issue": dashboardIssue,
        "dashboard.cra": dashboardCra,
        "dashboard.CashIndentList": dashboardCashIndentList,
        "dashboard.site-name": dashboardSiteName,
        "dashboard.siteVisitList.visit-type": dashboardSiteVisitListVisitType,
        "dashboard.others": dashboardOthers,
        "dashboard.ticket-number": dashboardTicketNumber,
        "dashboard.provide-eta-for-above-resolution":
            dashboardProvideEtaForAboveResolution,
        "dashboard.remark-history": dashboardRemarkHistory,
        "dashboard.vendor-matrix": dashboardVendorMatrix,
        "dashboard.transaction": dashboardTransaction,
        "dashboard.vendor-details": dashboardVendorDetails,
        "dashboard.site-visit": dashboardSiteVisit,
        "dashboard.atmIndentDetails.cash-fill-date":
            dashboardAtmIndentDetailsCashFillDate,
        "dashboard.upload": dashboardUpload,
        "dashboard.hpy-matrix": dashboardHpyMatrix,
        "dashboard.mtd-uptime": dashboardMtdUptime,
        "dashboard.down-call": dashboardDownCall,
        "dashboard.start-time": dashboardStartTime,
        "dashboard.ETA": dashboardEta,
        "dashboard.atmIndentDetails.indent-total":
            dashboardAtmIndentDetailsIndentTotal,
        "dashboard.ticket-summary": dashboardTicketSummary,
        "dashboard.assigned-atm": dashboardAssignedAtm,
        "dashboard.show-results": dashboardShowResults,
        "dashboard.atmIndentDetails.cash-100": dashboardAtmIndentDetailsCash100,
        "dashboard.assigned-atms.location": dashboardAssignedAtmsLocation,
        "dashboard.will-you-be-travelling-to-this-site":
            dashboardWillYouBeTravellingToThisSite,
        "dashboard.update-ticket": dashboardUpdateTicket,
        "dashboard.siteVisitList.site-visit-list":
            dashboardSiteVisitListSiteVisitList,
        "dashboard.updated": dashboardUpdated,
        "dashboard.atmIndentDetails.account": dashboardAtmIndentDetailsAccount,
        "dashboard.assigned-atm.grade": dashboardAssignedAtmGrade,
        "dashboard.atmIndentDetails": dashboardAtmIndentDetails,
        "dashboard.assigned-atm.uptime-trend": dashboardAssignedAtmUptimeTrend,
        "dashboard.atmIndentDetails.cash-500": dashboardAtmIndentDetailsCash500,
        "dashboard.select-customer-remark": dashboardSelectCustomerRemark,
        "dashboard.siteVisitList": dashboardSiteVisitList,
        "dashboard.are-you-at-this-site": dashboardAreYouAtThisSite,
        "dashboard.CashIndentList.cash-indent-Details":
            dashboardCashIndentListCashIndentDetails,
        "dashboard.remarks": dashboardRemarks,
        "dashboard.atm-no": dashboardAtmNo,
        "dashboard.time-out": dashboardTimeOut,
        "dashboard.enter-remark-here": dashboardEnterRemarkHere,
        "dashboard.CashIndentList.cash-fill-date":
            dashboardCashIndentListCashFillDate,
        "dashboard.start-travel": dashboardStartTravel,
        "dashboard.tarvel-duration": dashboardTarvelDuration,
        "dashboard.siteVisitList.site-desc": dashboardSiteVisitListSiteDesc,
        "dashboard.note-Swipe-the-ticket-to-perform-an-action":
            dashboardNoteSwipeTheTicketToPerformAnAction,
        "dashboard.expected-tat": dashboardExpectedTat,
        "dashboard.update": dashboardUpdate,
        "dashboard.Provide-ETA-for-site-visit": dashboardProvideEtaForSiteVisit,
        "dashboard.supervisory": dashboardSupervisory,
        "dashboard.ticket-details": dashboardTicketDetails,
        "dashboard.cash": dashboardCash,
        "dashboard.assigned-atm.bank": dashboardAssignedAtmBank,
        "dashboard.siteVisitList.end-date": dashboardSiteVisitListEndDate,
        "dashboard.assigned-atm.transaction-trend":
            dashboardAssignedAtmTransactionTrend,
        "dashboard.atmIndentDetails.cash-200": dashboardAtmIndentDetailsCash200,
        "dashboard.error": dashboardError,
        "dashboard.last-visited": dashboardLastVisited,
        "dashboard.number-of-assigned-machines":
            dashboardNumberOfAssignedMachines,
        "dashboard.started": dashboardStarted,
        "dashboard.problem": dashboardProblem,
        "dashboard.your-mode-of-travel": dashboardYourModeOfTravel,
        "dashboard.CashIndentList.account": dashboardCashIndentListAccount,
        "dashboard.hardware": dashboardHardware,
        "dashboard.siteVisitList.site-code": dashboardSiteVisitListSiteCode,
        "dashboard.bike-bus-rain-cab-auto": dashboardBikeBusRainCabAuto,
        "dashboard.target-mtd": dashboardTargetMtd,
        "dashboard.assigned-atm.mtd-txn-performance":
            dashboardAssignedAtmMtdTxnPerformance,
        "dashboard.time": dashboardTime,
        "dashboard.user": dashboardUser,
        "dashboard.assigned-atms.All": dashboardAssignedAtmsAll,
        "dashboard.not-started": dashboardNotStarted,
        "dashboard.start-conversation-with-out-agent":
            dashboardStartConversationWithOutAgent,
        "dashboard.uploaded-documents": dashboardUploadedDocuments,
        "dashboard.select-owner": dashboardSelectOwner,
        "dashboard.select-sub-call-type": dashboardSelectSubCallType,
        "dashboard.view-more": dashboardViewMore,
        "dashboard.machines": dashboardMachines,
        "dashboard.last-update-at": dashboardLastUpdateAt,
        "dashboard.owner": dashboardOwner,
        "dashboard.sub-call-type": dashboardSubCallType,
        "dashboard.created-Date": dashboardCreatedDate,
      };
}
