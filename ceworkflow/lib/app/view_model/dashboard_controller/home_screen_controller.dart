import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/extension/dictinct_extension.dart';
import 'package:ceworkflow/app/models/dashboard_models/all_machines_up_down_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/check_closure_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/global_travel_status_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/task_summery_filter_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/travel_status_mode.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/home_screen_repo.dart';
import 'package:ceworkflow/app/utils/date_formate.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/init_controller.dart';
import 'package:ceworkflow/packages/sampati/data/models/sampatti_login_prod_response_model.dart';
import 'package:ceworkflow/packages/sampati/data/models/update_work_mode_response_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class HomeScreenController extends ChangeNotifier {
  final _homeScreenRepo = HomeScreenRepo();

  HomeScreenResponse? homeScreenResponse = null;
  AllMachinesUpDownResponseModel? allMachinesUpDownResponseModel = null;
  TaskSummeryFilterResponseModel? taskSummeryFilterResponseModel;
  List<AtmFilter> atmFilters = [];
  List<BankFilter> bankFilters = [];
  List<SiteNameFilter> siteNameFilters = [];
  List<VendorFilter> vendorFilters = [];
  List<OwnerFilter> ownerFilters = [];
  List<ErrorType> errorType = [];
  List<DownTime> downTime = [];


  List<AtmFilter> selectedAtmFilters = [];
  List<BankFilter> selectedBankFilters = [];
  List<SiteNameFilter> selectedSiteNameFilters = [];
  List<VendorFilter> selectedVendorFilters = [];
  List<OwnerFilter> selectedOwnerFilters = [];
  List<ErrorType> selectedErrorType = [];
  List<DownTime> selectedDownTime = [];
  int selectedSortBy = -1;

  TextEditingController textEditingController = TextEditingController();
  static const _interval = Duration(seconds: 30);

  TravelStatusResponse? travelStatusResponse = null;
  CheckClosureResponseModel? checkClosureResponseModel;
  GlobalTravelStatusResponse? globalTravelStatusResponse = null;

  List<DownCallListElement> downTicket = [];
  List<DownCallListElement>? downTicketListFinal = [];

  List<DownCallListElement>? updatedTicket = null;
  List<DownCallListElement>? updatedTicketListFinal = [];

  List<DownCallListElement>? timeoutTicket = null;
  List<DownCallListElement>? timeoutTicketListFinal = [];

  List<SiteVisitList>? siteVisit = null;
  List<SiteVisitList>? siteVisitListFinal = [];

  List<AtmCashIndentList>? atmCashIndent = null;
  List<AtmCashIndentList>? atmCashIndentListFinal = [];

  String large = '';
  String small = '';

  Color lColor = Color(0XFF);
  Color sColor = Color(0XFF);

  Ref ref;

  bool isWIPWorkModePopupOpen = false;
  bool isTravellingModePopupOpen = false;

  HomeScreenController(this.ref);

  int controllerTabHome = 0;
  int controllerTabView = 0;

  Timer? timer;
  Timer? timer1;

  bool apiCallStart = false;
  bool isHomeAPILoaded = true;
  bool isAllMachinesLoaded = true;
  bool isRefreshPage = false;
  bool isTravelAPILoaded = true;

  String atmCount = "";

  clearAllData()
  {
    homeScreenResponse = null;
    allMachinesUpDownResponseModel = null;
    taskSummeryFilterResponseModel;
    atmFilters = [];
    bankFilters = [];
    siteNameFilters = [];
    vendorFilters = [];
    ownerFilters = [];
    errorType = [];
    downTime = [];
    selectedAtmFilters = [];
    selectedBankFilters = [];
    selectedSiteNameFilters = [];
    selectedVendorFilters = [];
    selectedOwnerFilters = [];
    selectedErrorType = [];
    selectedDownTime = [];
    selectedSortBy = -1;

    travelStatusResponse = null;
    globalTravelStatusResponse = null;

    downTicket = [];
    downTicketListFinal = [];

    updatedTicket = null;
    updatedTicketListFinal = [];

    timeoutTicket = null;
    timeoutTicketListFinal = [];

    siteVisit = null;
    siteVisitListFinal = [];

    atmCashIndent = null;
    atmCashIndentListFinal = [];

    large = '';
    small = '';

    lColor = Color(0XFF);
    sColor = Color(0XFF);

    isWIPWorkModePopupOpen = false;
    isTravellingModePopupOpen = false;

    controllerTabHome = 0;
    controllerTabView = 0;

    apiCallStart = false;
    isHomeAPILoaded = true;
    isAllMachinesLoaded = true;
    isRefreshPage = false;
    isTravelAPILoaded = true;

    atmCount = "";

    notifyListeners();
  }

  Future<int?> getHomeScreen(WidgetRef ref, {bool isNotInloop = true}) async {
    // if (isNotInloop) {
    //   homeScreenResponse = null;
    //   downTicket = [];
    //   updatedTicket = null;
    //   timeoutTicket = null;
    //   siteVisit = null;
    //   atmCashIndent = null;
    //   notifyListeners();
    // }

    if(homeScreenResponse != null)
    {
      isRefreshPage = true;
      notifyListeners();
    }else{
      isHomeAPILoaded = true;
      isAllMachinesLoaded = true;
      notifyListeners();
    }

    try {
      notifyListeners();
      final response = await _homeScreenRepo.getHomeScreenData(ref);

      if (response.keys.first == 'true') {
        downTicketListFinal = [];
        timeoutTicketListFinal = [];
        updatedTicketListFinal = [];
        siteVisitListFinal = [];
        atmCashIndentListFinal = [];

        homeScreenResponse = homeScreenResponseFromJson(response.values.first);
        large = homeScreenResponse!.atmStatusDto!.upAtmCount.toString();
        small = homeScreenResponse!.atmStatusDto!.downAtmCount.toString();

        //getCount();

        atmCount = "${homeScreenResponse != null ? homeScreenResponse!.atmStatusDto!.downAtmCount! + homeScreenResponse!.atmStatusDto!.upAtmCount! : ""}";

        sortTicket(ref);
        siteVisit = homeScreenResponse?.siteVisitList ?? [];

        atmCashIndent = homeScreenResponse?.atmCashIndentList ?? [];

        siteVisitListFinal?.addAll(siteVisit!);
        atmCashIndentListFinal?.addAll(atmCashIndent!);

        isHomeAPILoaded = false;
        isRefreshPage = false;
        isAllMachinesLoaded = false;
        notifyListeners();

        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getHomeScreen catch error $e");
    }
    return null;
  }

  Future<int?> getAllMachines(WidgetRef ref, String userName) async {


    try {

      isAllMachinesLoaded = true;
      notifyListeners();

      final response = await _homeScreenRepo.getAllMachinesData(ref, userName);

      if (response.keys.first == 'true') {

        allMachinesUpDownResponseModel = allMachinesUpDownResponseModelFromJson(response.values.first);

        large = allMachinesUpDownResponseModel!.upAtm.toString();
        small = allMachinesUpDownResponseModel!.downAtm.toString();
        isAllMachinesLoaded = false;
        notifyListeners();

        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getHomeScreen catch error $e");
    }
    return null;
  }

  Future<Map<String, dynamic>?> fetchLoginProdData(String userName, WidgetRef ref) async {
    try {
      final response = await _homeScreenRepo.getLoginTokensampatiProdData(userName, ref);
      if (response.keys.first == 'true') {

        SampattiLoginProdResponseModel sampattiLoginProdResponseModel = sampattiLoginProdResponseModelFromJson(response.values.first);

        await SharedPrefUtils.saveString('sampati_token', sampattiLoginProdResponseModel!.data!);
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'fetchLoginData catch error $e');
    }
    notifyListeners();
  }

  Future<Map<String, dynamic>?> updateWIPWorkMode({required String atmId, required String ticketNo, required String workMode,required WidgetRef ref}) async {
    try {
      isWIPWorkModePopupOpen = false;
      notifyListeners();
      final response = await _homeScreenRepo.updateWIPWorkModeData(ref: ref,atmId: atmId,ticketNo: ticketNo,workMode: workMode);
      if (response.keys.first == 'true') {
        UpdateWorkModeResponseModel updateWorkModeResponseModel = updateWorkModeResponseModelFromJson(response.values.first);
        if(updateWorkModeResponseModel.responseCode == 200)
        {
          ScaffoldMessenger.of(
              NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              content:
              Text(updateWorkModeResponseModel.data.message ?? 'Something went wrong, please try again later'),
            ),
          );
        }else{
          ScaffoldMessenger.of(
              NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content:
              Text(updateWorkModeResponseModel.message ?? 'Something went wrong, please try again later'),
            ),
          );
        }
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'updateWIPWorkMode catch error $e');


    }
    notifyListeners();
  }

  Future<int?> getTaskSummeryFilter({required WidgetRef ref}) async {

    try {
      final response = await _homeScreenRepo.getTaskSummeryFilterData(ref: ref);
      if (response.keys.first == 'true') {

        taskSummeryFilterResponseModel = taskSummeryFilterResponseModelFromJson(jsonEncode(response.values.first));

        atmFilters = taskSummeryFilterResponseModel!.atmFilters;
        bankFilters = taskSummeryFilterResponseModel!.bankFilters;
        siteNameFilters = taskSummeryFilterResponseModel!.siteNameFilters;
        vendorFilters = taskSummeryFilterResponseModel!.vendorFilters;
        ownerFilters = taskSummeryFilterResponseModel!.ownerFilters;
        errorType = taskSummeryFilterResponseModel!.errorType;
        downTime = taskSummeryFilterResponseModel!.downTime;

        notifyListeners();

        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTaskSummeryFilter catch error $e");
    }
  }

  clearFilter({required FilterTypeEnum filterTypeEnum})
  {

    selectedSortBy = -1;
    selectedDownTime = [];
    selectedAtmFilters = [];
    selectedBankFilters = [];
    selectedSiteNameFilters = [];
    selectedOwnerFilters = [];
    selectedVendorFilters = [];
    selectedErrorType = [];
    if(filterTypeEnum == FilterTypeEnum.downCall)
    {
      downTicket = downTicketListFinal!;
    }else if(filterTypeEnum == FilterTypeEnum.TimeOut)
    {
      timeoutTicket = timeoutTicketListFinal;
    }else if(filterTypeEnum == FilterTypeEnum.Update)
    {
      updatedTicket = updatedTicketListFinal;
    }
  }


  filterTaskSummery({required FilterTypeEnum filterTypeEnum})
  {
    if(filterTypeEnum == FilterTypeEnum.downCall)
    {
      List<DownCallListElement> data = sortGivenData(listData: downTicket, listDataFinal: downTicketListFinal);

      downTicket = data;

    }else if(filterTypeEnum == FilterTypeEnum.TimeOut)
    {
      List<DownCallListElement> data = sortGivenData(listData: timeoutTicket, listDataFinal: timeoutTicketListFinal);

      timeoutTicket = data;
    }else if(filterTypeEnum == FilterTypeEnum.Update)
    {
      List<DownCallListElement> data = sortGivenData(listData: updatedTicket, listDataFinal: updatedTicketListFinal);

      updatedTicket = data;
    }
    notifyListeners();
  }

  List<DownCallListElement> sortGivenData({required List<DownCallListElement>? listData, required List<DownCallListElement>? listDataFinal})
  {

    if(selectedSortBy == -1 && selectedDownTime.isEmpty && selectedAtmFilters.isEmpty && selectedBankFilters.isEmpty && selectedSiteNameFilters.isEmpty && selectedOwnerFilters.isEmpty && selectedVendorFilters.isEmpty && selectedErrorType.isEmpty)
    {
      listData = listDataFinal;
    }else{
      // listData = listDataFinal;

      listData = [];
      if(selectedDownTime.isNotEmpty)
      {
        // listData = [];
        selectedDownTime.toSet();
        for(var item in selectedDownTime)
        {
          List<DownCallListElement> data = listDataFinal!.where((value) =>
          value.downCall! >= item.min && value.downCall! <= item.max).toList();
          
          listData!.addAll(data);
        }
      }

      if(selectedAtmFilters.isNotEmpty)
      {
        // listData = [];
        listData!.addAll(listDataFinal!.where((e) {
          return selectedAtmFilters.any((term) => e.atmId!.contains(term.atmid));
        }).toList());

      }

      if(selectedBankFilters.isNotEmpty)
      {
        // listData = [];
        listData!.addAll(listDataFinal!.where((e) {
          return selectedBankFilters.any((term) => e.bank!.contains(term.bank));
        }).toList());
      }

      if(selectedSiteNameFilters.isNotEmpty)
      {
        // listData = [];
        listData!.addAll(listDataFinal!.where((e) {
          return selectedSiteNameFilters.any((term) => e.siteName!.contains(term.siteName));
        }).toList());
      }

      if(selectedOwnerFilters.isNotEmpty)
      {
        // listData = [];
        listData!.addAll(listDataFinal!.where((e) {
          return selectedOwnerFilters.any((term) => e.owner!.contains(term.owner));
        }).toList());
      }

      if(selectedVendorFilters.isNotEmpty)
      {
        // listData = [];
        listData!.addAll(listDataFinal!.where((e) {
          return selectedVendorFilters.any((term) => e.vendor!.contains(term.vendor));
        }).toList());
      }

      if(selectedErrorType.isNotEmpty)
      {
        // listData = [];
        listData!.addAll(listDataFinal!.where((e) {
          return selectedErrorType.any((term) => e.error!.contains(term.errorTypeCategory));
        }).toList());
      }

      if(selectedSortBy == 0)
      {

        // listData = listDataFinal;
      }else if(selectedSortBy == 1)
      {
        listData!.sort((a, b) => customFormatDate(b.createdDate!).compareTo(customFormatDate(a.createdDate!)));
      }else if(selectedSortBy == 2)
      {
        listData!.sort((b, a) => customFormatDate(a.createdDate!).compareTo(customFormatDate(b.createdDate!)));
      }else if(selectedSortBy == 3)
      {
        // listData = listDataFinal;
        listData!.sort((a, b) => a.priorityScore!.compareTo(b.priorityScore!));
      }else if(selectedSortBy == 4)
      {
        // listData = listDataFinal;
        listData!.sort((a, b) => b.priorityScore!.compareTo(a.priorityScore!));
      }
    }

    listData!.toSet();
    var distinctList = listData.distinctBy((x) => x.ticketNumber!).toList();

    return distinctList;
  }

  sortTicket(WidgetRef ref) async {
    downTicket = homeScreenResponse != null
        ? homeScreenResponse!.downCallList!
            // .where((obj) => obj.isUpdated != 1 && obj.isTimedOut != 1)
            // .map((obj) => obj)
            // .toList()
        : [];

    // downTicket.sort((b, a) => a.flagStatus!.compareTo(b.flagStatus!));
    downTicketListFinal?.addAll(downTicket!);

    updatedTicket = homeScreenResponse != null
        ? homeScreenResponse!.updatedList!
            // .where((obj) => obj.isUpdated == 1 && obj.isTimedOut == 0)
            // .map((obj) => obj)
            // .toList()
        : [];

    // updatedTicket!.sort((b, a) => a.flagStatus!.compareTo(b.flagStatus!));
    updatedTicketListFinal?.addAll(updatedTicket!);

    timeoutTicket = homeScreenResponse != null
        ? homeScreenResponse!.timedOutList!
            // .where((obj) => obj.isTimedOut == 1 && obj.isUpdated == 0)
            // .map((obj) => obj)
            // .toList()
        : [];
    // timeoutTicket!.sort((b, a) => a.flagStatus!.compareTo(b.flagStatus!));
    timeoutTicketListFinal?.addAll(timeoutTicket!);

    await getTravelStatus(ref);
    notifyListeners();
  }

  getTravelStatus(WidgetRef ref) async {
    // travelStatusResponse = null;
    if(travelStatusResponse != null)
    {
      isRefreshPage = true;
      notifyListeners();
    }else{
      isTravelAPILoaded = true;
      notifyListeners();
    }
    try {

      final response = await _homeScreenRepo.getTravelStatusData(ref);

      if (response.keys.first == 'true') {

        travelStatusResponse = travelStatusResponseFromJson(response.values.first);

        // showPopup(travelStatusResponse!, ref);

      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTravelStatus catch error $e");
    }
    isTravelAPILoaded = false;
    isRefreshPage = false;
    notifyListeners();
  }

  checkTicketClosure(WidgetRef ref, String ticketNumber, String atmId) async {

      isTravelAPILoaded = true;
      notifyListeners();
    try {

      var body = {
        "ticketNumber":ticketNumber,
        "atmId":atmId
      };

      final response = await _homeScreenRepo.checkTicketClosureData(ref,body);
      if (response.keys.first == 'true') {
        checkClosureResponseModel = checkClosureResponseModelFromJson(response.values.first);
        if(checkClosureResponseModel!.responseCode == 200)
        {
          if(checkClosureResponseModel!.data.isClosed == 1)
          {
            await ref.read(homeScreenController).updateWIPWorkMode(atmId: atmId, ticketNo: ticketNumber, workMode: "COORDINATION", ref: ref);
          }
        }
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTravelStatus catch error $e");
    }
    isTravelAPILoaded = false;
    isRefreshPage = false;
    notifyListeners();
  }

  Future<int?> getGlobalTravelStatus(WidgetRef ref) async {
    globalTravelStatusResponse = null;
    notifyListeners();

    try {
      final response = await _homeScreenRepo.getGlobalTravelStatusData(ref);

      if (response.keys.first == 'true') {

        globalTravelStatusResponse =
            globalTravelStatusResponseFromJson(response.values.first);

        notifyListeners();
        return globalTravelStatusResponse!.isTravelling!;
      }

      return -1;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getGlobalTravelStatus catch error $e");

      rethrow;
    }
  }

  getCount() {
    if (homeScreenResponse!.atmStatusDto!.upAtmCount! >
        homeScreenResponse!.atmStatusDto!.downAtmCount!) {

      lColor = Color(0XFFFFAD0E);
      sColor = Color(0XFFD9160B);
    } else {
      large = homeScreenResponse!.atmStatusDto!.downAtmCount!.toString();
      small = homeScreenResponse!.atmStatusDto!.upAtmCount!.toString();
      lColor = Color(0XFFD9160B);
      sColor = Color(0XFFFFAD0E);
    }


    notifyListeners();
  }

  Future<void> showPopup(TravelStatusResponse travelStatusResponse, WidgetRef ref) async {
    bool showTravelPopup =
        await SharedPrefUtils.getBool('showTravelPopup') ?? true;

    if (!isTravellingModePopupOpen) {
      if (travelStatusResponse.isTravelling == 1
          // && travelStatusResponse.isDurationCrossed == 1
      ) {
        // await SharedPrefUtils.saveBool('showTravelPopup', false);

        DownCallListElement? downCallListElement = await getTicketDetals(
            homeScreenResponse,
            travelStatusResponse.atmId!,
            travelStatusResponse.ticketNumber!);

        if (downCallListElement != null) {
          isTravellingModePopupOpen = true;
          notifyListeners();
          DialogUtils.showCustomDialogStillTraveling(
              NavigationService.navigatorKey.currentState!.context,
              ref,
              downCallListElement,
              travelStatusResponse.atmId!,
              travelStatusResponse.ticketNumber!);
        } else {
          ScaffoldMessenger.of(
                  NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content:
                  Text('Ticket not Found\nSomething went wrong ,Try again !!!!'),
            ),
          );
        }
      } else if (travelStatusResponse.isTravelling == 0) {
        await SharedPrefUtils.saveBool('showTravelPopup', true);
      }
    }
  }

  Future<DownCallListElement?> getTicketDetals(
      HomeScreenResponse? homeScreenResponse,
      String atmId,
      String ticketNo) async {
    if (homeScreenResponse != null) {
      // return homeScreenResponse.downCallList?.firstWhere(
      //   (obj) =>
      //      ,
      //   orElse: () => null, // Provide a default value (null) if no element is found
      // );
      List<DownCallListElement>? searchList = homeScreenResponse.downCallList ?? [];
      searchList.addAll(homeScreenResponse.timedOutList ?? []);
      searchList.addAll(homeScreenResponse.updatedList ?? []);
      for (DownCallListElement obj in searchList) {
        if ((obj.atmId?.toLowerCase().compareTo(atmId.toLowerCase())) == 0 &&
            (obj.ticketNumber?.toLowerCase().compareTo(ticketNo.toLowerCase())) == 0) {
          return obj;
        }
      }
      return null;
    } else {
      return null;
    }
  }

  searchByDowncall(String input) async {
    // if (input.length == 0) {
    //   return;
    // }
    input = await input.toLowerCase();

    downTicket?.clear();

    List<DownCallListElement> result = downTicketListFinal!
        .where((e) =>
            "${e.ticketNumber ?? ''}".toLowerCase().contains(input) ||
            "${e.atmId ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input))
        .toList();

    downTicket?.clear();

    downTicket?.addAll(result);

    result.clear();

    notifyListeners();
  }

  searchBytimeoutTicket(String input) async {
    // if (input.length == 0) {
    //   return;
    // }
    input = await input.toLowerCase();

    timeoutTicket?.clear();

    List<DownCallListElement> result = timeoutTicketListFinal!
        .where((e) =>
            "${e.ticketNumber ?? ''}".toLowerCase().contains(input) ||
            "${e.atmId ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input))
        .toList();

    timeoutTicket?.clear();

    timeoutTicket?.addAll(result);

    result.clear();

    notifyListeners();
  }

  searchByupdatedTicket(String input) async {
    // if (input.length == 0) {
    //   return;
    // }
    input = await input.toLowerCase();

    updatedTicket?.clear();

    List<DownCallListElement> result = updatedTicketListFinal!
        .where((e) =>
            "${e.ticketNumber ?? ''}".toLowerCase().contains(input) ||
            "${e.atmId ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input))
        .toList();

    updatedTicket?.clear();

    updatedTicket?.addAll(result);

    result.clear();

    notifyListeners();
  }

  searchBySiteVisit(String input) async {
    // if (input.length == 0) {
    //   return;
    // }
    input = await input.toLowerCase();

    siteVisit?.clear();

    List<SiteVisitList> result = siteVisitListFinal!
        .where((e) =>
            "${e.ticketNumber ?? ''}".toLowerCase().contains(input) ||
            "${e.siteCode ?? ''}".toLowerCase().contains(input))
        .toList();

    siteVisit?.clear();

    siteVisit?.addAll(result);

    result.clear();

    notifyListeners();
  }

  searchByAtmCashIndent(String input) async {
    // if (input.length == 0) {
    //   return;
    // }
    input = await input.toLowerCase();

    atmCashIndent?.clear();

    List<AtmCashIndentList> result = atmCashIndentListFinal!
        .where((e) =>
            "${e.atmCode ?? ''}".toLowerCase().contains(input) ||
            "${e.cra ?? ''}".toLowerCase().contains(input))
        .toList();

    atmCashIndent?.clear();

    atmCashIndent?.addAll(result);

    result.clear();

    notifyListeners();
  }

  bool isStartBackground = true;

  changeBackgroundStatus({required bool value})
  {
    isStartBackground = value;
    notifyListeners();
  }

  getCurrentLocation() async {
    try{
      await Geolocator.requestPermission();
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
            .showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Something went wrong ,Location permission denied !!!!'),
          ),
        );

        return null;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      await SharedPrefUtils.saveString("latitude", position.latitude.toString() ?? "");
      await SharedPrefUtils.saveString("longitude", position.longitude.toString() ?? "");
      String latitude = await SharedPrefUtils.getString('latitude') ?? '';
      String longitude = await SharedPrefUtils.getString('longitude') ?? '';

      ExceptionHandler().exceptionLog(msg: "Location Latitude $latitude, longitude: $longitude");

    }catch (e)
    {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong ,Location permission denied !!!!'),
        ),
      );
    }

  }

  void startApiCalls(WidgetRef ref) {
      apiCallStart = true;
      timer = Timer.periodic(Duration(minutes: 1), (Timer timer) async {
        await ref.read(initController).checkInternet();

        await getCurrentLocation();
        // if(isStartBackground) {
          await getHomeScreen(ref, isNotInloop: false);
        // }

        if (textEditingController.text.length != 0) {
          if (controllerTabView == 0) {
            searchByDowncall(textEditingController.text);
          }
          if (controllerTabView == 1) {
            searchBySiteVisit(textEditingController.text);
          }
          if (controllerTabView == 2) {
            searchBytimeoutTicket(textEditingController.text);
          }
          if (controllerTabView == 3) {
            searchByupdatedTicket(textEditingController.text);
          }
          if (controllerTabView == 4) {
            searchByAtmCashIndent(textEditingController.text);
          }
        }
      });
      notifyListeners();

  }

  void startWIPWorkModeApiCalls({required WidgetRef ref}) {
    timer1 = Timer.periodic(Duration(minutes: 5), (Timer timer) async {

        if(travelStatusResponse != null && travelStatusResponse!.message == "WIP AT SITE")
        {
          Vibrate.vibrateWithPauses([
            const Duration(milliseconds: 1000),
            const Duration(milliseconds: 1000),
            const Duration(milliseconds: 1000),
          ]);

          if(!isWIPWorkModePopupOpen)
          {
            isWIPWorkModePopupOpen = true;
            notifyListeners();

            DialogUtils.showCustomDialogWIPWorkMode(context: NavigationService.navigatorKey.currentState!.context, ref: ref, atmId: travelStatusResponse!.atmId!, ticketNo: travelStatusResponse!.ticketNumber!, workMode: "COORDINATION");
          }
        }

        if (travelStatusResponse != null && travelStatusResponse!.isTravelling == 1) {

          if (!isTravellingModePopupOpen) {
            DownCallListElement? downCallListElement = await getTicketDetals(
                homeScreenResponse,
                travelStatusResponse!.atmId!,
                travelStatusResponse!.ticketNumber!);

            if (downCallListElement != null) {
              Vibrate.vibrateWithPauses([
                const Duration(milliseconds: 1000),
                const Duration(milliseconds: 1000),
                const Duration(milliseconds: 1000),
              ]);
              isTravellingModePopupOpen = true;
              notifyListeners();
              DialogUtils.showCustomDialogStillTraveling(
                  NavigationService.navigatorKey.currentState!.context,
                  ref,
                  downCallListElement,
                  travelStatusResponse!.atmId!,
                  travelStatusResponse!.ticketNumber!);
            } else {
              // Vibrate.vibrateWithPauses([
              //   const Duration(milliseconds: 500),
              //   const Duration(milliseconds: 500),
              //   const Duration(milliseconds: 500),
              // ]);

             await checkTicketClosure(ref, travelStatusResponse!.ticketNumber!, travelStatusResponse!.atmId!);

              // ScaffoldMessenger.of(
              //     NavigationService.navigatorKey.currentState!.context)
              //     .showSnackBar(
              //   SnackBar(
              //     backgroundColor: Colors.red,
              //     content:
              //     Text('Ticket not Found\nSomething went wrong ,Try again !!!!'),
              //   ),
              // );
            }
          }

      }
    });
    notifyListeners();

  }

  void stopTimer() {
    apiCallStart = false;

    timer?.cancel();
    timer1?.cancel();
  }
}

final homeScreenController = ChangeNotifierProvider<HomeScreenController>((ref) {
  return HomeScreenController(ref);
});

