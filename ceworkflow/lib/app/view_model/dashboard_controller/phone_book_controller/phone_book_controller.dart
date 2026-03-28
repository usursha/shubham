
import 'dart:convert';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/models/phone_book_model/add_contact_response_model.dart';
import 'package:ceworkflow/app/models/phone_book_model/contact_list_response_model.dart';
import 'package:ceworkflow/app/models/phone_book_model/contact_request_model.dart';
import 'package:ceworkflow/app/repository/phone_book_repo/phone_book_repo.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhoneBookController extends ChangeNotifier {
  final _phoneBookRepo = PhoneBookRepo();
  Ref ref;
  List<ContactListResponseModel> contactList = [];
  AddContactResponseModel? addContactResponseModel;
  bool isContactLoading = true;
  PhoneBookController(this.ref);

  Future<int?> getContactList({required String userName}) async {
    try {
      Map<String, dynamic> body = {
        "username": userName,
      };
    
      final response = await _phoneBookRepo.getContactListData(ref, body);

      if (response.keys.first == 'true') {
        contactList = contactListResponseModelFromJson(response.values.first);
        isContactLoading = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getContactList catch error $e");
    }
    return null;
  }

  Future<int?> saveContact({required ContactRequestModel model}) async {
    try {
      Map<String, dynamic> body = {
        "name":model.name,
        "phoneNumber":model.phoneNumber,
        "email":model.email,
        "username":model.username
      };

      final response = await _phoneBookRepo.saveContactData(ref, body);

      if (response.keys.first == 'true') {
        addContactResponseModel = addContactResponseModelFromJson(response.values.first);
        ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
            .showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(addContactResponseModel!.message ?? "Record Saved"),
          ),
        );
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getContactList catch error $e");
    }
    return null;
  }
}

final phoneBookController = ChangeNotifierProvider<PhoneBookController>((ref) {
  return PhoneBookController(ref);
});
