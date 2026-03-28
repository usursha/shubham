import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/table_data_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/group_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_creation_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_details_update_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_status_chnage_entity.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../domain/entity/bulk_upload_entity.dart';
import '../../domain/entity/chnage_password_entity.dart';
import '../widgets/table_data_list_widget.dart';

class BulkUploadState extends Equatable {
  final BlocStatus status;
  final BlocStatus groupListStatus;
  final BlocStatus singleUserCreationStatus;
  final BlocStatus changeUserActivationStatus;
  final BlocStatus changePasswordStatus;
  final BlocStatus userCreationStatus;
  final BlocStatus updateUserDetailsStatus;
  final BlocStatus bulkUserUploadStatus;
  final String errorMsg;
  final bool isPasswordShow;
  final bool fetchData;
  final UsersListResponseEntity? userListResponseEntity;
  final List<TableDataModel> employees;
  late final TableDataSource? employeeDataSource;
  final ChangePasswordEntity? changePasswordEntity;
  final UserCreationEntity? userCreationEntity;
  final UserStatusChangeEntity? userStatusChangeEntity;
  final UserDetailsUpdateEntity? userDetailsUpdateEntity;
  final GroupListEntity? groupListEntity;
  final String? selectedGroupName;
  bool? userStatus;
  final BulkUserUploadEntity? bulkUserUploadEntity;
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  final userNameController1 = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final groupNameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final emailController = TextEditingController();

  BulkUploadState(
      {this.status = BlocStatus.initial,
      this.groupListStatus = BlocStatus.initial,
      this.singleUserCreationStatus = BlocStatus.initial,
      this.changeUserActivationStatus = BlocStatus.initial,
      this.changePasswordStatus = BlocStatus.initial,
      this.userCreationStatus = BlocStatus.initial,
      this.updateUserDetailsStatus = BlocStatus.initial,
      this.bulkUserUploadStatus = BlocStatus.initial,
      this.userStatus,
      this.errorMsg = '',
      this.userListResponseEntity,
      this.isPasswordShow = true,
      this.fetchData = false,
      this.employees = const [],
      this.employeeDataSource,
      this.changePasswordEntity,
      this.userCreationEntity,
      this.userStatusChangeEntity,
      this.userDetailsUpdateEntity,
      this.groupListEntity,
      this.selectedGroupName,
      this.bulkUserUploadEntity});

  @override
  List<Object?> get props => [
        errorMsg,
        status,
        groupListStatus,
        changeUserActivationStatus,
        changePasswordStatus,
        userCreationStatus,
        updateUserDetailsStatus,
        bulkUserUploadStatus,
        userStatus,
        userListResponseEntity,
        employees,
        employeeDataSource,
        changePasswordEntity,
        userNameController,
        passwordController,
        userCreationEntity,
        userStatusChangeEntity,
        userDetailsUpdateEntity,
        groupListEntity,
        selectedGroupName,
        fetchData,
        singleUserCreationStatus,
        bulkUserUploadEntity,
        changePasswordEntity
      ];

  BulkUploadState copyWith(
      {BlocStatus? status,
      BlocStatus? groupListStatus,
      BlocStatus? singleUserCreationStatus,
      BlocStatus? changeUserActivationStatus,
      BlocStatus? changePasswordStatus,
      BlocStatus? userCreationStatus,
      BlocStatus? updateUserDetailsStatus,
      BlocStatus? bulkUserUploadStatus,
      bool? userStatus,
      bool? fetchData,
      String? errorMsg,
      UsersListResponseEntity? userListResponseEntity,
      List<TableDataModel>? employees,
      TableDataSource? employeeDataSource,
      ChangePasswordEntity? changePasswordEntity,
      TextEditingController? userNameController,
      TextEditingController? passwordController,
      UserCreationEntity? userCreationEntity,
      UserStatusChangeEntity? userStatusChangeEntity,
      UserDetailsUpdateEntity? userDetailsUpdateEntity,
      GroupListEntity? groupListEntity,
      BulkUserUploadEntity? bulkUserUploadEntity,
      final String? selectedGroupName}) {
    return BulkUploadState(
        status: status ?? this.status,
        errorMsg: errorMsg ?? this.errorMsg,
        groupListStatus: groupListStatus ?? this.groupListStatus,
        changeUserActivationStatus:
            changeUserActivationStatus ?? this.changeUserActivationStatus,
        singleUserCreationStatus:
            singleUserCreationStatus ?? this.singleUserCreationStatus,
        changePasswordStatus: changePasswordStatus ?? this.changePasswordStatus,
        userCreationStatus: userCreationStatus ?? this.userCreationStatus,
        updateUserDetailsStatus:
            updateUserDetailsStatus ?? this.updateUserDetailsStatus,
        bulkUserUploadStatus: bulkUserUploadStatus ?? this.bulkUserUploadStatus,
        userStatus: userStatus ?? this.userStatus,
        fetchData: fetchData ?? this.fetchData,
        userListResponseEntity:
            userListResponseEntity ?? this.userListResponseEntity,
        employees: employees ?? this.employees,
        employeeDataSource: employeeDataSource ?? this.employeeDataSource,
        changePasswordEntity: changePasswordEntity ?? this.changePasswordEntity,
        userCreationEntity: userCreationEntity ?? this.userCreationEntity,
        userStatusChangeEntity:
            userStatusChangeEntity ?? this.userStatusChangeEntity,
        userDetailsUpdateEntity:
            userDetailsUpdateEntity ?? this.userDetailsUpdateEntity,
        groupListEntity: groupListEntity ?? this.groupListEntity,
        selectedGroupName: selectedGroupName ?? this.selectedGroupName,
        bulkUserUploadEntity:
            bulkUserUploadEntity ?? this.bulkUserUploadEntity);
  }
}
