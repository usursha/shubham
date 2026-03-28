// ignore_for_file: inference_failure_on_function_invocation

import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/packages/sampati/data/models/sampatti_login_prod_response_model.dart';
import 'package:ceworkflow/packages/sampati/data/models/token_sampati_model.dart';
import 'package:ceworkflow/packages/sampati/data/repository/auth_repo/sampati_repo.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TokenSampatiController extends ChangeNotifier {
  final _myRepo = SampatiRepo();

  TokenSampatiResponse? tokenSampatiResponse;
  SampattiLoginProdResponseModel? sampattiLoginProdResponseModel;

  Future<Map<String, dynamic>?> fetchLoginData(String userName) async {
    try {
      final response = await _myRepo.getLoginTokensampatiData(userName, userName);
      debugPrint("login data response ${response}");
      if (response.keys.first == 'true') {
        tokenSampatiResponse = tokenSampatiResponseFromJson(response.values.first);
        debugPrint("sampatti token data ${tokenSampatiResponse!.data!}");
        await SharedPrefUtils.saveString('sampati_token', tokenSampatiResponse!.data!);
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'fetchLoginData catch error $e');

      // if (e.toString().contains("401")) {
      //   DialogUtils.showUnauthorisedDialog(
      //       context,
      //       'There was an error while login',
      //       "Unauthorised Request: 401",
      //       () {});
      // } else {
      //   DialogUtils.showCustomError(
      //       context, 'There was an error while login', e.toString());
      // }
    }
    notifyListeners();
  }

  clearAllData()
  {
    tokenSampatiResponse = null;
    sampattiLoginProdResponseModel = null;
    notifyListeners();
  }
}

final tokenSampatiController =
    ChangeNotifierProvider<TokenSampatiController>((ref) {
  return TokenSampatiController();
});
