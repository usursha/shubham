import 'dart:convert';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/extension/dictinct_extension.dart';
import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_list_filter_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_response.dart';
import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_details_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/ticket_history_response_model.dart';
import 'package:ceworkflow/app/models/tab_model.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/assigned_atm_repo.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/filter_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/atm_detail_model/atm_owner_filter_model.dart';
import '../../../models/atm_detail_model/atm_sub_category_model.dart';

class AssignedAtmController extends ChangeNotifier {
  final _assignedAtmRepo = AssignedAtmRepo();

  String selectedTab = "All";
  int selectedTabCount = 0;
  int sortSelectedTab = -1;
  int selectedSortBy = -1;
  String selectedAllTab = "";
  DateTime? selectedDate;
  TextEditingController searchController = TextEditingController();

  List<ATMSubCategoryModel>? atmSubCategoryModel;
  AssignedAtmDetailsResponse? assignedAtmDetailsResponse = null;
  TicketHistoryResponseModel? ticketHistoryResponseModel = null;
  List<TicketData> selectedTabList = [];
  List<TicketData> filterTabList = [];
  bool isAtmHistoryLoading = false;
  List<AtmOwnerFilterModel> atmOwnerFilter = [];
  List<AtmOwnerFilterModel>? atmOwnerFilterNull = null;

  List<AssignedAtmResponse> assignedAtmResponse = [];
  bool isATMDataLoaded = true;

  List<AssignedAtmResponse> assignedAtmResponseFinal = [];


  AssignAtmFilterResponseModel? assignAtmFilterResponseModel;

  Ref ref;
  AssignedAtmController(this.ref);

  int selectedFilterTab = 0;

  List<FilterModel> filterHeadingList = [
    FilterModel(index: 0, value: "Location"),
    FilterModel(index: 1, value: "Bank"),
    FilterModel(index: 2, value: "ATM ID"),
  ];
  List<String> selectedFilterLocation = [];
  List<String> selectedFilterBank = [];
  List<String> selectedFilterATM = [];
  bool isFilterLoaded = false;
  bool isAssignedATMsLoaded = false;

  List<AssignedAtmFilterATMData> atmFilterList = [];
  List<AssignedATMFilterBankData> bankFilterList = [];
  List<AssignedATMFilterLocationData> locationFilterList = [];

  applyFilter()
  {

    List<AssignedAtmResponse> finalResult = [];
    if(selectedFilterLocation.isEmpty && selectedFilterBank.isEmpty && selectedFilterATM.isEmpty)
    {
      finalResult = assignedAtmResponseFinal;
    }else{
      for(var location in selectedFilterLocation)
      {
        finalResult.addAll(assignedAtmResponseFinal.where((element) => element.location == location).toList());
      }
      for(var bank in selectedFilterBank)
      {
        finalResult.addAll(assignedAtmResponseFinal.where((element) => element.bank == bank).toList());
      }
      for(var atm in selectedFilterATM)
      {
        finalResult.addAll(assignedAtmResponseFinal.where((element) => element.atmId == atm).toList());
      }

      finalResult.toSet();

    }

    var distinctData = finalResult.distinctBy((x) => x.atmId!).toList();
    assignedAtmResponse = distinctData;
    notifyListeners();
  }

  clearFilter()
  {
    selectedFilterLocation = [];
    selectedFilterBank = [];
    selectedFilterATM = [];
    assignedAtmResponse = assignedAtmResponseFinal;
    notifyListeners();
  }

  Future<int?> getAssignedAtm() async {
    assignedAtmResponse = [];
    isATMDataLoaded = true;
    assignedAtmResponseFinal = [];
    notifyListeners();

    try {
      final response = await _assignedAtmRepo.getAssignedAtmData(ref);

      if (response.keys.first == 'true') {

        assignedAtmResponse = assignedAtmResponseFromJson(response.values.first);
        assignedAtmResponseFinal.addAll(assignedAtmResponse!);
        isATMDataLoaded = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtm catch error: $e");
    }
  }

  Future<int?> getAssignedAtmFilter() async {

    try {
      isFilterLoaded = true;
      notifyListeners();
      final response = await _assignedAtmRepo.getAssignedAtmFilterData(ref);

      if (response.keys.first == 'true') {

        assignAtmFilterResponseModel = assignAtmFilterResponseModelFromJson(response.values.first);
        atmFilterList = assignAtmFilterResponseModel!.atmFilters;
        bankFilterList = assignAtmFilterResponseModel!.bankFilters;
        locationFilterList = assignAtmFilterResponseModel!.locationName;
        isFilterLoaded = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtm catch error: $e");
    }
  }

  Future<Map<String, dynamic>?> getAtmOwner()async{
    // if (atmOwnerFilter.isEmpty) {
    //   print('atmOwnerFilter is empty');
    //   return null;
    // }
    Map<String, dynamic> atmOwnerFilterMap = {
      'filters': atmOwnerFilter.map((filter) => filter.toJson()).toList(),
    };


    try{

      final response = await _assignedAtmRepo.getAtmOwnerFilter(atmOwnerFilterMap,ref,);
      if (response.keys.first == 'true') {
        // Ensure we check if the response is valid before parsing
        var data = response.values.first;
        if (data != null) {
          atmOwnerFilterNull = assignedAtmOwnerFilterFromJson(data);
          atmOwnerFilter.addAll(atmOwnerFilterNull ?? []);
        } else {
          atmOwnerFilterNull = [];
        }
        notifyListeners();
        return response;
      }
      return null;
    }
    catch(e){
      ExceptionHandler().exceptionLog(msg: "getAtmOwner catch error: $e");
      return null;
    }

  }

  void applyTimeFilter(String selectedTime) {
    DateTime parsedTime = DateTime.parse(selectedTime);

    // filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails
    //     .where((ticket) {
    //   DateTime ticketTime = DateTime.parse(ticket.closeDate);
    //   return ticketTime.isAfter(parsedTime); // Adjust the comparison as needed
    // })
    //     .toList();

    notifyListeners();
  }
  void updateSelectedCategory(int index) {
    selectedSortBy = index;
    notifyListeners();
  }
  clearAtmDetailsFilter({required String type})
  {

    selectedSortBy = -1;;
    // filterTicketShortDetails = [];
    atmOwnerFilter = [];
    atmSubCategoryModel = [];
    atmOwnerFilterNull= [];

    // if(type == tabNames[0].)
    // {
    //   downTicket = downTicketListFinal!;
    // }else if(filterTypeEnum == FilterTypeEnum.TimeOut)
    // {
    //   timeoutTicket = timeoutTicketListFinal;
    // }else if(filterTypeEnum == FilterTypeEnum.Update)
    // {
    //   updatedTicket = updatedTicketListFinal;
    // }
  }


  searchTicket({required String value})
  {
    final trimmedValue = value.trim().toLowerCase();

    if(trimmedValue.isNotEmpty)
    {
      filterTabList = [];
      for(var item in selectedTabList)
      {
        List<Ticket> ticketData = item.data.where((ticket) => ticket.ticketNumber!.toLowerCase().contains(trimmedValue.toLowerCase())).toList();
        if(ticketData.isNotEmpty)
        {
          filterTabList.add(TicketData(date: item.date, data: ticketData));
        }
        selectedTabCount = 0;
        for(var item in filterTabList)
        {
          selectedTabCount += item.data.length;
        }
      }
      // filterTabList = selectedTabList.where((e)
      // {
      //   return e.data.where((ticket) => ticket.ticketNumber.contains(trimmedValue)).isNotEmpty;
      // }).toList();

    }else{
      filterTabList = selectedTabList;
    }
    notifyListeners();

  }

  Future<int?> getAssignedAtmDetails(String atmid) async {
    Map<String, String> body = {"atmid": atmid};
    try {
      final response =
          await _assignedAtmRepo.getAssignedAtmDetailsData(body, ref);
      if (response.keys.first == 'true') {

        assignedAtmDetailsResponse =
            assignedAtmDetailsResponseFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtmDetails catch error $e");
    }
  }

  Future<int?> getAtmSubcategoryFilter(String owner) async {
    Map<String, String> body = {"broadCategory": owner};
    try {
      final response =
      await _assignedAtmRepo.getAtmSubCategory(body, ref);
      if (response.keys.first == 'true') {

        atmSubCategoryModel =
            assignedAtmSubCategoryFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAtmSubcategoryFilter catch error $e");
    }
  }

  Future<int?> getAssignedAtmTicketHistory(String atmid) async {

    Map<String, String> body = {"atmid": atmid,"nticket":'10'};
    isAtmHistoryLoading = true;
    notifyListeners();
    try {
      final response =
      await _assignedAtmRepo.getAssignedAtmTicketHistoryData(body, ref);
      if (response.keys.first == 'true') {
        debugPrint("atm ticket response ${response.values.first}");
        ticketHistoryResponseModel = ticketHistoryResponseModelFromJson(jsonEncode(response.values.first));
        debugPrint("atm ticket response after e ${response.values.first}");
        selectedTabList = ticketHistoryResponseModel!.data.tabData[0].ticketData;
        debugPrint("atm ticket response after d ${response.values.first}");
        filterTabList = ticketHistoryResponseModel!.data.tabData[0].ticketData;
        debugPrint("atm ticket response after f ${response.values.first}");
        filterTicketHistory(type: selectedTab);
        isAtmHistoryLoading = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtmTicketHistory catch error $e");
    }
  }

  filterTicketHistory({required String type})
  {
    // if(type == "Communication")
    // {
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails.where((element) => element.eventGroup == "Communication").toList();
    // }else if(type == "Cash")
    // {
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails.where((element) => element.eventGroup == "Cash").toList();
    // }else if(type == "Others")
    // {
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails.where((element) => element.eventGroup == "Others").toList();
    // }else if(type == "Supervisory")
    // {
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails.where((element) => element.eventGroup == "Supervisory").toList();
    // }else if(type == "Hardware Fault")
    // {
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails.where((element) => element.eventGroup == "Hardware Fault").toList();
    // }else if(type == "Total")
    // {
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails.where((element) => element.eventGroup == "Communication").toList();
    // }else{
    //   filterTicketShortDetails = ticketHistoryResponseModel!.ticketShortDetails;
    // }

    selectedTabList = ticketHistoryResponseModel!.data.tabData.where((item) => item.tabName == type).first.ticketData;
    filterTabList = selectedTabList;
    selectedTabCount = 0;
    for(var item in filterTabList)
    {
      selectedTabCount += item.data.length;
    }
    searchController.text = "";
    notifyListeners();
  }

  searchByAtmId(String input) async {
    input = await input.toLowerCase();


    List<AssignedAtmResponse> result = assignedAtmResponseFinal
        .where((e) =>
            "${e.atmId ?? ''}".toLowerCase().contains(input) ||
            "${e.bank ?? ''}".toLowerCase().contains(input) ||
            "${e.location ?? ''}".toLowerCase().contains(input))
        .toList();

    assignedAtmResponse = result;

    notifyListeners();
  }
}

final assignedAtmController =
    ChangeNotifierProvider<AssignedAtmController>((ref) {
  return AssignedAtmController(ref);
});
