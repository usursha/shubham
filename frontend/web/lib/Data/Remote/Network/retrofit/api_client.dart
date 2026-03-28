import 'package:dio/dio.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST('cm-dashboard/ce-mtd-uptime')
  Future<String?> getMtdDataSingleUser(@Body() Map<String, dynamic> requestBody);

  @POST('oauth/cm_login')
  Future<String?> login(@Body() Map<String, dynamic> requestBody);

  @POST('oauth/refreshAccessToken')
  Future<String?> refreshAuthToken(@Body() Map<String, dynamic> requestBody);

  @POST('oauth/logout')
  Future<String?> logOut(@Body() Map<String, dynamic> requestBody);

  @GET('cm-dashboard/details')
  Future<String?> getDashBoardData();

  @GET('cm-dashboard/counts')
  Future<String?> getCmDashBoardCount();

  @GET('task/list/ce')
  Future<String?> getRaisedTicketData();

  @GET('task/all-tickets-count')
  Future<String?> getAllTicketCountData();

  @GET('task/list/rejectection-reason')
  Future<String?> getRaisedTicketRejectectionReason();

  @POST('task/action-kafka/approved')
  Future<String?> approveTicket(@Body() Map<String, dynamic> requestBody);

  @POST('task/action-kafka/rejected')
  Future<String?> rejectTicket(@Body() Map<String, dynamic> requestBody);

  @GET('task/getCeOpenTicketDetails_newResponse/{ceUserName}')
  Future<String?> getTicketsOfCEs(
    @Path('ceUserName') String ceUserName,
  );

  @POST('task/get-all-tickets-on-index/{cmUserId}/{index}')
  Future<String?> getTicketsOfCm(
    @Path('cmUserId') String cmUserName,
    @Path('index') int index,
  );

  @POST('task/downloadFile')
  //@DioResponseType(ResponseType.bytes)
  Future<String?> downloadTicketDocument(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/getTicketDetailsByNumber')
  Future<String?> getBreakTicketData(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/getcreation_details')
  Future<String?> getTicketCreationDetails(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/get_trans_target')
  Future<String?> getTransactionTarget(@Body() Map<String, dynamic> requestBody);

  @POST('task/ticketEtaUpdateDocuments')
  Future<String?> getTicketETAUpdateDocuments(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/getRemarkHistory-cm')
  Future<String?> getRemarkHistoryTicketData(@Body() Map<String, dynamic> requestBody);

  @POST('atm/nticketAtmHistory')
  Future<String?> getTicketHistoryData(@Body() Map<String, dynamic> requestBody);

  //@POST('gateway/task/getntickets_hostory')
  @POST('task/get_n_tickets_history')
  Future<String?> getnticketsHostory(@Body() Map<String, dynamic> requestBody);

  @POST('task/n-tickets-history')
  Future<String?> getNTicketsHistory(@Body() Map<String, dynamic> requestBody);

  @GET('Cm_portalATMDetails/uptime_active/{ceUserName}')
  Future<String?> getCEMTDUptime(@Path('ceUserName') String ceUserName);

  @GET('Cm_portalATMDetails/Ce_details/{ceUserName}')
  Future<String?> getCEDetails(@Path('ceUserName') String ceUserName);

  @GET('Cm_portalATMDetails/counts/{ceUserName}')
  Future<String?> getCERaisedTicketCount(@Path('ceUserName') String ceUserName);

  @GET('Cm_portalATMDetails/counts/{ceUserId}')
  Future<String?> getCEBreakDownTicketDetails(@Path('ceUserId') String ceUserName);

  @GET('Cm_portalATMDetails/get_CMUnderCEAtmDetails/{ceUserName}')
  Future<String?> getCEsATMDetails(@Path('ceUserName') String ceUserName);

  @POST('synergy/atmUptime')
  Future<String?> getCEUptimeStatus(@Body() Map<String, dynamic> requestBody);

  @GET('Cm_portalATMDetails/get-cm-atm-details/{cmUserName}')
  Future<String?> getCMAtmDetails(@Path('cmUserName') String cmUserName);

  @GET('Cm_portalATMDetails/download-csv-atm-index/{cmUserName}')
  Future<String?> getCsvAtmIndex(@Path('cmUserName') String cmUserName);

  @GET('Cm_portalATMDetails/download-excel-atm-index/{cmUserName}')
  Future<String?> getExcelAtmIndex(@Path('cmUserName') String cmUserName);

  @GET('cm-dashboard/getCmSynopsisDetails')
  Future<String?> getCmSynopsisDetails();

  @GET('dashboard-portal/activeMachine')
  Future<String?> getActiveMachineGraphData();

  @GET('dashboard-portal/currentUptime')
  Future<String?> getCurrentUpTimeGraphData();

  @GET('sampatti/get-transaction-last-updated-date-time')
  Future<String?> getSampatiTrasactionDate();

  @POST('sampatti/getatmdetailssampatti')
  Future<String?> getSampatiUptimeTrend(@Body() Map<String, dynamic> requestBody);

  @GET('dashboard-portal/numberOfCes')
  Future<String?> getNumberOfCesGraphData();

  @POST('cm-dashboard/update')
  Future<int?> updateFlagStatus(@Body() Map<String, dynamic> requestBody);

  @GET('task/getCeOpenTicketDetails/all')
  Future<String?> getCeAllTicketDetailsAll();

  //@POST('task/addcomments')
  //@POST('ticket/addCommentWithEtaByCm')
  @POST('ticket/Comment-EtaByCm')
  Future<String?> submitComment(@Body() Map<String, dynamic> requestBody);

  @GET('task/getCeOpenTicketDetails/open')
  Future<String?> getCeOpenTicketDetailsAll();

  ///index atm up and down
  @GET('atm/getIndexOfUpDawnAtmForCm')
  Future<String?> getAllAtmUpAndDown();

  @GET('Cm_portalATMDetails/ticket_details/{atmId}')
  Future<String?> getCeAtmSiteDetails(@Path('atmId') String atmId);

  @GET('task/atm/{atmId}/{ceId}')
  Future<String?> getSingleAtmTicketDetails(@Path('atmId') String atmId, @Path('ceId') String ceId);

  @POST('task/atmUptime')
  Future<String?> getMTDupTimeForAtm(@Body() Map<String, dynamic> requestBody);

  @POST('task/ATMTicketsRaisedCount')
  Future<String?> getRaisedForAtm(@Body() Map<String, dynamic> requestBody);

  @POST('task/ce-machine-up-down-count')
  Future<String?> getMachinesCountForCes(@Body() Map<String, dynamic> requestBody);

  @POST('task/travel-details')
  Future<String?> getEtaTravelDetails(@Body() Map<String, dynamic> requestBody);

  @POST('summary/report')
  Future<dynamic> downloadSummaryReports(@Body() Map<String, dynamic> requestBody);

  @POST('audit/report')
  Future<dynamic> downloadAuditReports(@Body() Map<String, dynamic> requestBody);

  @POST('owner/subcallType/list/portal')
  Future<String?> getOwnerList(@Body() Map<String, dynamic> requestBody);

  @POST('owner/broad-category')
  Future<String?> getSubCallTypeList(@Body() Map<String, dynamic> requestBody);

  @POST('customer/remark/list')
  Future<String?> getCustomerList(@Body() Map<String, dynamic> requestBody);

  @PUT('task/update_pin_tickets')
  Future<String?> updateTicketFlagStatus(@Body() Map<String, dynamic> requestBody);

  // @POST('summary/report')
  // Future<dynamic> downloadCsvFile(@Body() Map<String, dynamic> requestBody);

  @GET('Cm_portalATMDetails/download-csv/{ceUserName}')
  Future<dynamic> downloadCsvFile(@Path('ceUserName') String ceUserName);

  @GET('dashboard/up-down-atmCount-forCE/{ceUserName}')
  Future<dynamic> machinesCount(@Path('ceUserName') String ceUserName);

  @GET('Cm_portalATMDetails/download-excel/{ceUserName}')
  Future<dynamic> downloadExcelFile(@Path('ceUserName') String ceUserName);

  // @POST('audit/report')
  // Future<dynamic> downloadExcelFile(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/ticketAllocationDetails')
  Future<dynamic> ticketAllocationDetails(@Body() Map<String, dynamic> requestBody);

  @POST('sampatti/get-dashboard-data')
  Future<dynamic> smaptiMtdUptime(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/api/flagged-tickets')
  Future<dynamic> indexFlaggedTicket(@Body() Map<String, dynamic> requestBody);

  @POST('ticket/getTicketDetailsByAtmId')
  Future<dynamic> photoVideoGallery(@Body() Map<String, dynamic> requestBody);

  @GET('dashboard-portal/fetch-status')
  Future<String?> fetchApiStatus();
}
