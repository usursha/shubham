import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/models/dashboard_models/target_mtd_assigned_atm_model.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/home_screen_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TargetMtdAssignedAtmController extends ChangeNotifier {
  final _homeScreenRepo = HomeScreenRepo();

  List<TargetMtdAssignedAtmResponse>? targetMtdAssignedAtmResponse = null;

  List<TargetMtdAssignedAtmResponse> targetMtdAssignedAtmFinal = [];
  Ref ref;
  TargetMtdAssignedAtmController(this.ref);

  Future<int?> getTargetMtdAssignedAtm() async {
    try {
      final response = await _homeScreenRepo.getTargetMtdAssignedAtmData(ref);

      if (response.keys.first == 'true') {

        targetMtdAssignedAtmResponse =
            targetMtdAssignedAtmResponseFromJson(response.values.first);
        targetMtdAssignedAtmFinal.addAll(targetMtdAssignedAtmResponse!);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtm catch error $e");
    }
  }

  //========= search ==============================

  // searchByAtmId(String atmId) {
  //   var result = targetMtdAssignedAtmResponse?.firstWhere(
  //     (atmList) => atmList.atmId == atmId,
  //   );

  //   notifyListeners();
  // }

  searchByAtmId(String input) async {
    input = await input.toLowerCase();


    targetMtdAssignedAtmResponse?.clear();
    targetMtdAssignedAtmResponse?.clear();


    List<TargetMtdAssignedAtmResponse> result = targetMtdAssignedAtmFinal
        .where((e) => e.atmId!.toLowerCase().contains(input))
        .toList();

    targetMtdAssignedAtmResponse?.clear();

    targetMtdAssignedAtmResponse?.addAll(result);

    result.clear();

    notifyListeners();
  }

  //============ Filter Methods ======================
}

final targetMtdAssignedAtmController =
    ChangeNotifierProvider<TargetMtdAssignedAtmController>((ref) {
  return TargetMtdAssignedAtmController(ref);
});
