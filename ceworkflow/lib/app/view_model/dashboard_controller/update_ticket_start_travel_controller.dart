import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/models/dashboard_models/start_travel_request.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/home_screen_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpdateTicketStartTravelController extends ChangeNotifier {
  final _homeScreenRepo = HomeScreenRepo();

  StartTravelRequest? startTravelResponse = null;
  String selectedAtSite = '';
  String selectedOptionWorkMode = '';
  String selectedOptionTravel = '';
  String selectedOptionTravelMode = '';
  DateTime? selectedDate = null;
  TimeOfDay? selectedTime = null;
  String ETADate = "";
  String startTime = "";
  String travelDurationTime = "";
  TextEditingController tec = TextEditingController();
    Ref ref;
  UpdateTicketStartTravelController(this. ref);

  Future<int?> addStartTravel(StartTravelRequest startTravelRequest) async {
    try {
      final response =
          await _homeScreenRepo.addStartTravelRepo(startTravelRequest,ref);

      if (response.keys.first == 'true') {

        startTravelResponse = startTravelRequestFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "addStartTravel catch error $e");
    }
  }

  void reset() {
    ETADate = "";
    startTime = "";
    travelDurationTime = "";
    tec.text = '';

    selectedDate = null;
    selectedTime = null;
    this.notifyListeners();
  }
}

final updateTicketStartTravelController =
    ChangeNotifierProvider<UpdateTicketStartTravelController>((ref) {
  return UpdateTicketStartTravelController(ref);
});
