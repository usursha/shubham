import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/extension/dictinct_extension.dart';
import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_response.dart';
import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/search_all_bank_model.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/assigned_atm_repo.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/home_screen_repo.dart';
import 'package:ceworkflow/app/utils/date_formate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchScreenController extends ChangeNotifier {
  final _homeScreenRepo = HomeScreenRepo();
  final _assignedAtmRepo = AssignedAtmRepo();

  HomeScreenResponse? getTicketResponse = null;
  List<DownCallListElement> ticketList = [];
  bool isLoader = false;
  List<DownCallListElement>? ticketListFinal = [];

  List<AssignedAtmResponse>? allAtmResponse = null;

  List<AssignedAtmResponse> allAtmResponseFinal = [];

  List<SearchAllBankResponse>? allBankResponse = null;
  List<SearchAllBankResponse> allBankResponseFinal = [];

  List<SearchAllBankResponse>? allLocationResponse = null;
  List<SearchAllBankResponse> allLocationResponseFinal = [];
  Ref ref;
  SearchScreenController(this.ref);

  final TextEditingController textEditingController = TextEditingController();

  clearAllData()
  {
    getTicketResponse = null;
    ticketList = [];
    isLoader = false;
    ticketListFinal = [];
    allAtmResponse = null;
    allAtmResponseFinal = [];
    allBankResponse = null;
    allBankResponseFinal = [];
    allLocationResponse = null;
    allLocationResponseFinal = [];
    notifyListeners();
  }

  void getTicketScreen(WidgetRef ref) async {
    ticketList = [];
    ticketListFinal = [];
    isLoader = true;
    notifyListeners();

    try {
      final response = await _homeScreenRepo.getHomeScreenData(ref);

      if (response.keys.first == 'true') {

        getTicketResponse = homeScreenResponseFromJson(response.values.first);

        ticketList = getTicketResponse?.downCallList ?? [];
        ticketList.addAll(getTicketResponse?.timedOutList ?? []);
        ticketList.addAll(getTicketResponse?.updatedList ?? []);

        ticketListFinal = ticketList;
        isLoader = false;
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTicketScreen catch error $e");

      if (e.toString().contains("401")) {
        // DialogUtils.showUnauthorisedDialog(
        //     NavigationService.navigatorKey.currentContext!,
        //     'Invalid Access Token!!!',
        //     "Unauthorised Request: 401", () {
        //   ref.read(appInitController).logoutUser();
        // });

        // ref.read(appInitController).logoutUser();
      } else {
        // DialogUtils.showCustomError(
        //     NavigationService.navigatorKey.currentContext!,
        //     'There was an error ',
        //     '');
      }
    }
  }

  Future<int?> getAllAtm() async {
    allAtmResponse?.clear();
    allAtmResponseFinal = [];
    notifyListeners();

    try {
      final response = await _assignedAtmRepo.getAssignedAtmData(ref);

      if (response.keys.first == 'true') {

        allAtmResponse = assignedAtmResponseFromJson(response.values.first);
        allAtmResponseFinal.addAll(allAtmResponse!);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAllAtm catch error $e");
    }
    notifyListeners();
  }

  Future<int?> getAllBank() async {
    allBankResponse?.clear();
    allBankResponseFinal = [];
    notifyListeners();

    try {
      final response = await _assignedAtmRepo.getAllBankData(ref);

      if (response.keys.first == 'true') {

        allBankResponse = searchAllBankResponseFromJson(response.values.first);
        allBankResponseFinal.addAll(allBankResponse!);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAllBank catch error $e");
    }
    notifyListeners();
  }

  Future<int?> getAllLocation() async {
    allLocationResponse?.clear();
    allLocationResponseFinal = [];
    notifyListeners();

    try {
      final response = await _assignedAtmRepo.getAllLocationData(ref);

      if (response.keys.first == 'true') {

        allLocationResponse =
            searchAllBankResponseFromJson(response.values.first);
        allLocationResponseFinal.addAll(allLocationResponse!);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAllLocation catch error $e");
    }
    notifyListeners();
  }

  searchByAtmId(String input) async {
    if (input.length == 0) {
      return;
    }
    // isLoader = true;
    // notifyListeners();
    input = await input.toLowerCase();

    List<AssignedAtmResponse> result = allAtmResponseFinal
        .where((e) => "${e.atmId ?? ''}".toLowerCase().contains(input))
        .toList();

    allAtmResponse = result.distinctBy((x) => x.atmId!).toList();

    isLoader = false;
    notifyListeners();
  }

  searchByTicket(String input) async {
    if (input.length == 0) {
      return;
    }
    isLoader = true;
    notifyListeners();
    input = await input.toLowerCase();

    ticketList = [];
    List<DownCallListElement> result = await ticketListFinal!
        .where((e) => "${e.ticketNumber ?? ''}".toLowerCase().contains(input.toLowerCase()))
        .toList();
    ticketList = result.distinctBy((x) => x.ticketNumber!).toList();

    // ticketList.sort((a, b) => a.ticketNumber!.compareTo(b.ticketNumber!));
    ticketList.sort((a, b) => a.ticketNumber!.compareTo(b.ticketNumber!));
    isLoader = false;
    notifyListeners();
  }

  searchByBank(String input) async {
    if (input.length == 0) {
      return;
    }
    isLoader = true;
    notifyListeners();
    input = await input.toLowerCase();

    allBankResponse = [];

    List<SearchAllBankResponse> result = allBankResponseFinal
        .where((e) => "${e.bank ?? ''}".toLowerCase().contains(input.toLowerCase()))
        .toList();

    allBankResponse = result.distinctBy((x) => x.bank!).toList();
    isLoader = false;
    notifyListeners();
  }

  searchByLocation(String input) async {
    if (input.length == 0) {
      return;
    }
    isLoader = true;
    notifyListeners();
    input = await input.toLowerCase();

    List<SearchAllBankResponse> result = allLocationResponseFinal
        .where((e) => "${e.location ?? ''}".toLowerCase().contains(input))
        .toList();


    allLocationResponse = result.distinctBy((x) => x.location!).toList();

    isLoader = false;
    notifyListeners();
  }
}

final searchScreenController =
    ChangeNotifierProvider<SearchScreenController>((ref) {
  return SearchScreenController(ref);
});
