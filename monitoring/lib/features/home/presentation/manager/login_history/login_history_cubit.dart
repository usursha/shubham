import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/features/home/data/models/login_history_model.dart';
import 'package:monitoring/features/home/domain/use_cases/login_history_uc.dart';
import 'package:monitoring/utils/extensions/date_extensions.dart';

import '../../../../../common_libs.dart';

part 'login_history_state.dart';

class LoginHistoryCubit extends Cubit<LoginHistoryState> {
  final LoginHistoryUseCase loginHistoryUseCase;
  LoginHistoryCubit({required this.loginHistoryUseCase})
      : super(const LoginHistoryState(status: BlocStatus.initial)) {
    setDefaultSelectedTime();
    generateTimeSlots();
  }

  ValueNotifier<List<({String val, String val24})>> timeSlots =
      ValueNotifier([]);
  ValueNotifier<({String val, String val24})?> selectedTime =
      ValueNotifier(null);

  // Function to generate time slots from 12:00 AM to 11:45 PM in 15-minute intervals
  void generateTimeSlots() {
    timeSlots.value = [];
    DateTime time = DateTime(2025, 1, 1, 0, 0); // Start at 12:00 AM
    while (time.day < 2) {
      timeSlots.value.add((val: time.hhmma, val24: time.HHmm));
      time = time.add(const Duration(minutes: 15)); // Increase by 15 minutes
    }
    print("time slots ${timeSlots.value}");
  }

  // Set the default selected time as the closest 15-minute interval to the current time
  void setDefaultSelectedTime() {
    print("setDefaultSelectedTime");
    DateTime currentTime = DateTime.now();
    int minutes = currentTime.minute;
    int remainder = minutes % 15;

    DateTime closestTime;
    if (remainder < 15) {
      // Round down if within 15 minutes
      closestTime = currentTime.subtract(Duration(minutes: remainder));
    } else {
      // Round up if within 15 or more minutes
      closestTime = currentTime.add(Duration(minutes: 15 - remainder));
    }

    // print("formattedcurrenttime time $formattedClosestTime");
    selectedTime.value = (val: closestTime.hhmma, val24: closestTime.HHmm);
    print("selected time ${selectedTime.value}");
  }

  int highestUserCount(List<LoginHistory> list) => list
      .reduce((current, next) =>
          current.highestUserLoginCount > next.highestUserLoginCount
              ? current
              : next)
      .highestUserLoginCount;

  void get7daysLoginHistory() async {
    print("get 7 daysLoginHistory Called");
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var body = {'time': selectedTime.value?.val24 ?? "00:00"};

      var response = await loginHistoryUseCase.call(
          params: UseCaseRequestModel(body: json.encode(body)));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            status: BlocStatus.success,
            loginHistory: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
