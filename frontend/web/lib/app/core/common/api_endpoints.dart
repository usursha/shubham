import 'package:ops360/app/config/flavors/src/config.dart';
import 'package:ops360/app/config/flavors/src/properties.dart';

class ApiEndpoints {
  ApiEndpoints._internal();

  static String baseUrl = Flavor.I.getString(Keys.baseUrl) ?? 'https://ops360uat.hitachi-payments.com/';
  static String baseUrlV1 = "${baseUrl}v1/";
  static String baseUrlV2 = "${baseUrl}v2/";

  static String loginURL = '${baseUrlV1}oauth/cm-login';
  static String usersListUrl = "${baseUrl}user-service/list";
  static String changePasswordUrl = "${baseUrl}user-service/set-password";
  static String bulkUserCreation = "${baseUrl}user-service/bulk-upload";
  static String enableUser = "${baseUrl}user-service/activateAndDeactivateUser";
  static String updateUserDetails = "${baseUrl}user-service/update/admin_user";
  static String groupList = "${baseUrl}group-service/group/list";
  static String createSingleUser = "${baseUrl}user-service/create";
  static String ceListURL = '${baseUrlV1}atm/getCmCeMappingList';
  static String nTicketHistoryURL = '${baseUrl}task/n-tickets-history';
  static String recentTicketsURL = '${baseUrl}task/atm';
  static String photoVideoURL = '${baseUrl}ticket/getatm_photo_details';
  static String atmListURL = '${baseUrlV1}atm/getCeAssignedAtmList';
  static String submitMappingListURL = '${baseUrlV1}atm/updateInActCeAtmMapping';
  static String indexFlaggedTicket = '${baseUrlV1}ticket/api/flagged-tickets';
  static String photoVideoGallery = '${baseUrl}ticket/getTicketDetailsByAtmId';
  static String logout = '${baseUrlV1}oauth/logout';
  static String csvFileDownload = '${baseUrl}Cm_portalATMDetails/download-csv';
  static String excelFileDownload = '${baseUrl}Cm_portalATMDetails/download-excel';
  static String updateFlaggedStatusURL = '${baseUrl}task/update_pin_tickets';
  static String monthListUrl = '${baseUrl}portal/leaderboard/month';
  static String leaderBoardDataUrl = '${baseUrl}portal/leaderboard/data';
  static String totalTeamMember = '${baseUrl}portal/scoreboard/count/stats';
  static String scorecardFilterData = '${baseUrl}portal/incentive/Cm-my-scorcard-monthly-filter';
  static String scorecardListing = '${baseUrl}portal/incentive/Cm-my-scorcard-list';
  static String teamLBSearchData = '${baseUrl}portal/team-leaderboard/list-data';
  static String teamLBFilterData = '${baseUrl}portal/team-leaderboard/filter-data';
  static String teamLBListing = '${baseUrl}portal/team-leaderboard/details';
  static String searchUrl = "${baseUrl}portal/leaderboard/search";
  static String leaderBoardFilterDataUrl = "${baseUrl}portal/leaderboard/filter";
  static String leaderBoardDownFileUrl = "${baseUrl}portal/leaderboard/download/leaderBoardIncentiveExcelDownload";
  static String leaderBoardDownloadScvFileUrl = "${baseUrl}portal/leaderboard/download/leaderBoardIncentiveCSVDownload";
  static String indexOfTicketsListUrl = "${baseUrl}v2/task/Open-close-tickets";
  static String indexOfTicketsSearchSuggestionUrl = "${baseUrl}v2/task/portal/index-of-ticket/open-closed-ticket-suggestion";
  static String ticketHistoryUrl = "${baseUrl}v2/ticket/get-ticket-history";
  static String ticketHistorySearchUrl = "${baseUrl}v2/ticket/get-search-ticket-history";
  static String ticketDetailsUrl = "${baseUrl}v2/portal/ticket/details";
  static String ticketDetailsGalleryUrl = "${baseUrl}v2/ticket/document-details";
  static String ticketDetailsAllocationUrl = "${baseUrl}v2/ticket/get-allocation-details";
  static String ticketDetailsDowntimeUrl = "${baseUrl}v2/ticket/ticketDowntimeByATM";
  static String ticketDetailsMtdUptimeUrl = "${baseUrl}v2/atm/getBankNameAndAtmUpTime";
  static String ticketArchiveDropdownListUrl = "${baseUrl}v2/ticket/get-ticket-archive-dropdownList";
  static String ticketArchiveDownloadUrl = "${baseUrl}v2/ticket/get-ticketHistory-archive-all";
  static String ticketRemarkHistoryUrl = "${baseUrl}v2/ticket/get-remark-history";

  static String ticketDetailsAtmLocationDetailsUrl = "${baseUrl}v2/ticket/TicketAtmLocationDetails";

  ///Update Remark
  static String broadCategoryUrl = "${baseUrl}v2/owner/broad-category";
  static String subCallTypeUrl = "${baseUrl}v2/owner/subcallType/list/portal";
  static String customerRemarkUrl = "${baseUrl}v2/customer/remark/list";
  static String commentETAByCmUrl = "${baseUrl}v2/ticket/Comment-EtaByCm";

  ///Ce Wise Report
  static String ceWiseReportDataUrl = "${baseUrl}v2/portal/ceuptimereport/data";
  static String ceWiseExportUrl = "${baseUrl}v2/api/ceuptime-ticket-report/export";
  static String ceWiseReportDateUrl = "${baseUrl}v2/portal/ceuptimereport/mtd-date";
  static String ceWiseReportFilterDataUrl = "${baseUrl}v2/portal/ceuptimereport/filter";
  static String ceWiseReportSearchDataUrl = "${baseUrl}v2/portal/ceuptimereport/search";
  static String ceWiseReportDownloadDataUrl = "${baseUrl}v2/portal/ceuptimereport/download";

  ///DashBoard 2.0 endPoints
  static String cMWiseBankListMtdUptime = "${baseUrlV2}atm/CMWiseBankListMtdUptime";
  static String ticketRaised = "${baseUrlV2}dashboard/tickets/raised/categories";
  static String activeMachine = "${baseUrlV2}dashboard-portal/activeMachine";
  static String indexOfAtmListUrl = "${baseUrl}v2/atm/CM-All-Atm-List-pagenation";
  static String indexOfAtmMtdUptime = "${baseUrl}v2/atm/CMWiseBankListMtdUptime";
  static String indexOfAtmMachines = "${baseUrl}v2/dashboard-portal/activeMachine";
  static String indexOfAtmTargetMtd = "${baseUrl}v2/atm/transaction/summary";
  static String indexOfAtmTicketRaised = "${baseUrl}v2/dashboard/tickets/raised/categories";
  static String atmDetailsMtdUptime = "${baseUrl}v2/atm/getBankNameAndAtmUpTime";
  static String atmDetailsTicketRaised = "${baseUrl}v2/atm/singleAtmWise-tickets/categories";
  static String statusAndDownTimeUrl = "${baseUrl}v2/atm/getAtmUpDownStatusAndDownTime";
  static String indexOfAtmCmCountUrl = "${baseUrl}dashboard-portal/numberOfCes";
  static String indexOfAtmFilterDataUrl = "${baseUrl}v2/atm/Index-Of-Atm-filters";
  static String indexOfAtmDownloadExcelUrl = "${baseUrl}v2/Cm_portalATMDetails/download-excel-atm-index";
  static String indexOfAtmDownloadCsvUrl = "${baseUrl}v2/Cm_portalATMDetails/download-csv-atm-index";
  static String indexOfAtmSearchListUrl = "${baseUrl}v2/atm/search-All-Index-of-atm";
  static String atmDetailsUrl = "${baseUrl}v2/Cm_portalATMDetails/ticket_details";
  static String atmDetailsGalleryFilterDataUrl = "${baseUrl}v2/ticket/image/filters";
  static String atmDetailsGalleryListUrl = "${baseUrl}v2/ticket/getlist_ticketimage";
  static String atmDetailsGalleryImageDetailsRemarkDatesUrl = "${baseUrl}v2/ticket/get_formatted_eta_dates";
  static String atmDetailsGalleryImageDetailsUrl = "${baseUrl}v2/ticket/getlistatm_photo_details";
  static String atmTicketsFilters = "${baseUrl}v2/atm/Index-of-atm-tickets-List-options";
  static String cmSynopsisUrl = "${baseUrlV2}cm-dashboard/cm-synopsis-details";
  static String atmTickets = "${baseUrl}v2/atm/Index-of-atm-tickets-filter";
  static String searchList = "${baseUrl}v2/atm/search-list-Index-of-atm-tickets";

  // Profile
  static String languages = "${baseUrl}v1/language-service/LanguageList";

  static String getTranslations = "${baseUrl}v1/language-service";
  static String getPrivacyPolicy = "${baseUrl}v2/portal/privacy-policy/get-policy-details";

  static String profileURL = "${baseUrl}user-service/get";
  static String loginUpdatePassword = "${baseUrl}v2/portal/oauth/loginUpdatePassword";

  static String updatePassword = "${baseUrl}v2/portal/oauth/update-password";

  //Reports
  static String downReportFilter = "${baseUrl}v2/portal/downreport/filter";

  static String downReports = "${baseUrl}v2/portal/downreport/data";

  static String downReportsSerachData = "${baseUrl}v2/portal/downreport/search";

  static String exportReport(String format) => "$baseUrl/v2/api/down-ticket-report/export?format=$format";

  /// report atm wise
  static String atmReportSearchUrl = "${baseUrl}v2/api/atmuptimereport/search";
  static String atmReportFilterUrl = "${baseUrl}v2/api/atmuptimereport/filter";
  static String atmReportListUrl = "${baseUrl}v2/api/atmuptimereport/data";
  static String atmReportBulkDownloadUrl = "${baseUrl}v2/api/ceuptime-ticket-report/export";
  static String atmReportDownloadBase64Url = "${baseUrl}v2/api/atmuptimereport/download";

  // Index of CE
  static String indexOfCEIndex = "${baseUrl}v2/indexOfCE/index-of-ce";
  static String indexOfCEIndexSearchData = "${baseUrl}v2/indexOfCE/index-of-ce-search";
  static String getTransactionLastUpdatedDateTime = "${baseUrl}sampatti/get-latest-transaction-updated-date-time";
  static String ceFilters = "${baseUrl}v2/indexOfCE/ce-filter";

  ///Ce Permanent Mapping
  static String permanentCeMappingExitedCeListURL = "${baseUrl}v2/portal/permanent/exited-ce-mapping-list";
  static String permanentCeMappingPrimaryCeDetailsURL = "${baseUrl}v2/portal/permanent/exited-ce-mapping/primary-ce-details";
  static String permanentCeMappingDataListURL = "${baseUrl}v2/portal/permanent/exited-ce-mapping/primary-ceAtm-details";
  static String permanentCeMappingFilterURL = "${baseUrl}v2/portal/permanent/exited-ce-mapping/ce-filter";
  static String permanentCeMappingSecondaryCesURL = "${baseUrl}v2/portal/permanent/exited-ce-mapping/secondary-ce-details";
  static String permanentCeMappingSubmitURL = "${baseUrl}v2/portal/permanent/exited-ce-mapping/submit-mapping";

  //CE Details page
  static String ceATMList = "${baseUrl}v2/atm/all-CE-atm-list-pagenation";
  static String ceATMListSearchData = "${baseUrl}v2/atm/search-all-CE-atm-list";
  static String ceATMTxnSummary = "${baseUrl}v2/atm/transaction/summary";
  static String ceWiseBankListMtdUptime = "${baseUrl}v2/atm/CEWiseBankListMtdUptime";
  static String ceMachineUpDownCount = "${baseUrl}v2/task/ce-machine-up-down-count";
  static String ceSummary = "${baseUrl}v2/Cm_portalATMDetails/Ce_details";

  /// Temp Mapping - Bulk Mapping
  static String tempCeLeaveListUrl = "${baseUrl}v2/portal/bulk-mapping/temp-ce-leave-list";
  static String bulkMappingAllCeUserDetails = "${baseUrl}v2/portal/bulk-mapping/all-ce-userdetails";
  static String bulkMappingUnMappedAtms = "${baseUrl}v2/portal/bulk-mapping/unmapped-atms";
  static String bulkMappingAtmDistance = "${baseUrl}v2/portal/bulk-mapping/unmapped/distance";
  static String bulkMappingAtmAssign = "${baseUrl}v2/portal/bulk-mapping/assign";
  static String bulkMappingFilterData = "${baseUrl}v2/portal/bulk-mapping/filter";

  ///Temp Ce Mapping
  static String tempCeLeaveList = '${baseUrl}v2/portal/bulk-mapping/temp-ce-leave-list';
  static String tampCeAtmDetails = '${baseUrl}v2/portal/temporary-ce-mapping/manual-mapping-atm-details';

  /// Temporary CE Auto Mapping
  static String temporaryCeAutoMappingFiltersURL = "${baseUrl}v2/portal/auto-mapping/auto-assign-filter";
  static String temporaryCeAutoMappingATMsURL = "${baseUrl}v2/portal/auto-mapping/auto-assign";
  static String temporaryCeAutoMappingRemainingCEListURL = "${baseUrl}v2/portal/auto-mapping/remaining-ceList";
  static String temporaryCeAutoMappingSubmitURL = "${baseUrl}v2/portal/auto-mapping/auto-assign";
  static String temporaryCeAutoMappingLeavingCEURL = "${baseUrl}v2/portal/bulk-mapping/temp-ce-leave-list";

  /// Notifications
  static String notifications = "${baseUrl}api/v2/notifications/filterNotification";

  static String notificationFilters = "${baseUrl}api/v2/notifications/filter";
  static String notificationCounts = "${baseUrl}api/v2/notifications/count";
  static String notificationSearchSuggestions = "${baseUrl}api/v2/notifications/search";

  /// Index of Ce Mapping
  static String modifyCeMappingAtmData = "${baseUrl}v2/portal/manage-temporary-ce/upcoming-leave-ce-atmDetails";

  /// Profile Urls
  static String uploadProfilePic = "${baseUrl}user-service/upload-image";
  static String deleteProfilePic = "${baseUrl}user-service/delete/";
  static String viewProfilePic = "${baseUrl}user-service/view/";
}
