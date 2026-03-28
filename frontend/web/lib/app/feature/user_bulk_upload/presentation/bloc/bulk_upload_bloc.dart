import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/login/data/model/sign_in_request_model.dart';
import 'package:ops360/app/feature/login/domain/use_cases/login_usecase.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/bulk_upload_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/chnage_password_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_request_model.dart'
    as ucsModel;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_details_update_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_status_change_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/use_cases/user_list_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../Utils/Constants/constants.dart';
import '../../../../../Utils/navigation_service.dart';
import '../../../../../commons/download_file/download_file.dart';
import '../../data/model/group_list_response_model.dart' as grst;
import '../../data/model/table_data_model.dart';
import '../widgets/table_data_list_widget.dart';
import 'bulk_upload_event.dart';
import 'bluk_upload_state.dart';

class BulkUploadBloc extends Bloc<BulkUploadEvent, BulkUploadState> {
  UserListUseCase userListUseCase;

  ChangePasswordUseCase changePasswordUseCase;

  UseCreationUseCase useCreationUseCase;

  UserStatusChangeUseCase userStatusChangeUseCase;

  UpdateUserDetailsUseCase updateUserDetailsUseCase;

  GroupListUseCase groupListUseCase;

  BulkUploadUseCase bulkUploadUseCase;

  BulkUploadBloc(
      {required this.userListUseCase,
      required this.changePasswordUseCase,
      required this.useCreationUseCase,
      required this.userStatusChangeUseCase,
      required this.updateUserDetailsUseCase,
      required this.groupListUseCase,
      required this.bulkUploadUseCase})
      : super(BulkUploadState()) {
    on<LoadDataEvent>(loginClickEvent);
    on<ChangePasswordEvent>(changePasswordEvent);
    on<UserCreationEvent>(userCreationEvent);
    on<UserStatusChangeEvent>(userStatusChangeEvent);
    on<GroupListEvent>(groupListEvent);
    on<DropDownEvent>(changeSelectedItem);
    on<BulkUserUploadEvent>(bulkUserUploadEvent);
    on<AlertDialogStatusEvent>(alertDialogStatusChange);
  }

  void loginClickEvent(
      LoadDataEvent event, Emitter<BulkUploadState> emit) async {
    try {
      print("load Data Called");
      emit(
        state.copyWith(status: BlocStatus.loading),
      );

      var response = await userListUseCase.call(params: "");
      response.fold(
        (fail) => emit(
          state.copyWith(
            status: BlocStatus.error,
            fetchData: false,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          final employeeDataSource =
              TableDataSource(employeeData: res.listElement);
          emit(state.copyWith(
              status: BlocStatus.success,
              userListResponseEntity: res,
              employeeDataSource: employeeDataSource,
              userCreationStatus: BlocStatus.initial));

          print(
              "employeeDataSource.rows.first  ${employeeDataSource.rows.first.getCells().toString()}");
        },
      );

      // final employeeDataSource = TableDataSource(employeeData: state.userListResponseEntity?.listElement ?? []);
      // emit(state.copyWith(status: BlocStatus.success,employeeDataSource: employeeDataSource),);
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void changePasswordEvent(
      ChangePasswordEvent event, Emitter<BulkUploadState> emit) async {
    try {
      emit(
        state.copyWith(changePasswordStatus: BlocStatus.loading),
      );

      var response = await changePasswordUseCase.call(
          params: UseCaseRequestModel(
              body: changePasswordRequestModelToJson(
                  event.changePasswordRequestModel)));
      response.fold(
        (fail) => emit(
          state.copyWith(
            changePasswordStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
              changePasswordStatus: BlocStatus.success,
              changePasswordEntity: res));
        },
      );

      // final employeeDataSource = TableDataSource(employeeData: state.userListResponseEntity?.listElement ?? []);
      // emit(state.copyWith(status: BlocStatus.success,employeeDataSource: employeeDataSource),);
    } catch (e) {
      print("loginClickEvent $e");
      state.copyWith(
          changePasswordStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void userCreationEvent(
      UserCreationEvent event, Emitter<BulkUploadState> emit) async {
    try {
      emit(
        state.copyWith(userCreationStatus: BlocStatus.loading),
      );

      var response = await useCreationUseCase.call(
          params: UseCaseRequestModel(
              body: ucsModel.userCreationRequestModelToJson(
                  event.userCreationRequestModel)));
      response.fold(
        (fail) => emit(
          state.copyWith(
            userCreationStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
              userCreationStatus: BlocStatus.success, userCreationEntity: res));
        },
      );

      // final employeeDataSource = TableDataSource(employeeData: state.userListResponseEntity?.listElement ?? []);
      // emit(state.copyWith(status: BlocStatus.success,employeeDataSource: employeeDataSource),);
    } catch (e) {
      print("loginClickEvent $e");
      state.copyWith(
          userCreationStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void userStatusChangeEvent(
      UserStatusChangeEvent event, Emitter<BulkUploadState> emit) async {
    try {
      emit(state.copyWith(changeUserActivationStatus: BlocStatus.loading));

      var response = await userStatusChangeUseCase.call(
          params: UseCaseRequestModel(
              body: userStatusChangeRequestModelToJson(
                  event.userStatusChangeRequestModel)));
      response.fold(
        (fail) => emit(
          state.copyWith(
            changeUserActivationStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
              changeUserActivationStatus: BlocStatus.success,
              userStatus: event.userStatus,
              fetchData: true,
              userStatusChangeEntity: res));

          print("Bloc fetchData ${state.fetchData}");
        },
      );

      // final employeeDataSource = TableDataSource(employeeData: state.userListResponseEntity?.listElement ?? []);
      // emit(state.copyWith(status: BlocStatus.success,employeeDataSource: employeeDataSource),);
    } catch (e) {
      print("loginClickEvent $e");
      state.copyWith(
          changeUserActivationStatus: BlocStatus.error,
          errorMsg: 'Try Again Later');
    }
  }

  void updateUserDetailsEvent(
      UpdateUserDetailsEvent event, Emitter<BulkUploadState> emit) async {
    try {
      emit(
        state.copyWith(updateUserDetailsStatus: BlocStatus.loading),
      );

      var response = await userStatusChangeUseCase.call(
          params: UseCaseRequestModel(
              body: userDetailsUpdateRequestModelToJson(
                  event.userStatusChangeRequestModel)));
      response.fold(
        (fail) => emit(
          state.copyWith(
            updateUserDetailsStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
              updateUserDetailsStatus: BlocStatus.success,
              userStatusChangeEntity: res));
        },
      );

      // final employeeDataSource = TableDataSource(employeeData: state.userListResponseEntity?.listElement ?? []);
      // emit(state.copyWith(status: BlocStatus.success,employeeDataSource: employeeDataSource),);
    } catch (e) {
      print("loginClickEvent $e");
      state.copyWith(
          updateUserDetailsStatus: BlocStatus.error,
          errorMsg: 'Try Again Later');
    }
  }

  void bulkUserUploadEvent(
      BulkUserUploadEvent event, Emitter<BulkUploadState> emit) async {
    try {
      emit(
        state.copyWith(bulkUserUploadStatus: BlocStatus.loading),
      );

      var response = await bulkUploadUseCase.call(
          params: UseCaseRequestModel(
              body:
                  bulkUploadRequestModelToJson(event.bulkUploadRequestModel)));
      print("bulk response ${response}");
      response.fold(
        (fail) => emit(
          state.copyWith(
            bulkUserUploadStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
              bulkUserUploadStatus: BlocStatus.success,
              bulkUserUploadEntity: res));
          print("res.data  ${res.data}");
          DownloadFileFromResponse().downLoadFile(
              base64Data: res.data, extension: 'bulk_upload_users.xlsx');
        },
      );

      // final employeeDataSource = TableDataSource(employeeData: state.userListResponseEntity?.listElement ?? []);
      // emit(state.copyWith(status: BlocStatus.success,employeeDataSource: employeeDataSource),);
    } catch (e) {
      print("loginClickEvent $e");
      state.copyWith(
          bulkUserUploadStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void groupListEvent(
      GroupListEvent event, Emitter<BulkUploadState> emit) async {
    try {
      emit(
        state.copyWith(groupListStatus: BlocStatus.loading),
      );

      var response = await groupListUseCase.call(params: "");
      response.fold(
        (fail) => emit(
          state.copyWith(
            groupListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
              groupListStatus: BlocStatus.success, groupListEntity: res));
        },
      );
    } catch (e) {
      state.copyWith(
          groupListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void changeSelectedItem(DropDownEvent event, Emitter<BulkUploadState> emit) {
    emit(state.copyWith(selectedGroupName: event.item));
  }

  void alertDialogStatusChange(
      AlertDialogStatusEvent event, Emitter<BulkUploadState> emit) {
    emit(state.copyWith(userCreationStatus: BlocStatus.initial));
  }

  List<String> addMobileNumber({required String mobileNumber}) {
    List<String> mobileList = [];
    mobileList.add(mobileNumber);
    return mobileList;
  }

  List<String> addGroupName({required String groupName}) {
    List<String> groupNameList = [];
    groupNameList.add(groupName);
    return groupNameList;
  }

  void addUserCreationModel(
      {required String userName,
      required String firstName,
      required String lastName,
      required String groupName,
      required String mobileNumber,
      required String email}) {
    print(
        "add new data ${userName} ${lastName} ${firstName} ${groupName} ${mobileNumber} ${email}");
    navState!.context.read<BulkUploadBloc>().add(UserCreationEvent(
        userCreationRequestModel: ucsModel.UserCreationRequestModel(
            username: userName,
            firstName: firstName,
            lastName: lastName,
            email: email,
            groupName: groupName,
            mobile: mobileNumber)));
  }

  List<String> getListFromData({required List<grst.ListElement> listItem}) {
    List<String> itemList = [];
    listItem.forEach((grst.ListElement e) {
      itemList.add(e.name ?? "");
    });
    return itemList;
  }

  Future<void> pickFile(BuildContext context) async {}

  // getListItem({required String data}){
  //   String item = "";
  //   grst.ListElement listElement = grst.ListElement(name: item);
  //   item = data;
  // }
}
