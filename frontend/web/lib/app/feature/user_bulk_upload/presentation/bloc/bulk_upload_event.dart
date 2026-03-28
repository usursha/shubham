import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/login/data/model/sign_in_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/bulk_upload_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/chnage_password_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_details_update_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_status_change_request_model.dart';

class BulkUploadEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadDataEvent extends BulkUploadEvent {
  @override
  List<Object?> get props => [];
  // List<TableDataModel> employees;
  // LoadDataEvent({required this.signInRequestModel});
}

class ChangePasswordEvent extends BulkUploadEvent {
  final ChangePasswordRequestModel changePasswordRequestModel;
  ChangePasswordEvent({required this.changePasswordRequestModel});
}

class UserCreationEvent extends BulkUploadEvent {
  final UserCreationRequestModel userCreationRequestModel;
  UserCreationEvent({required this.userCreationRequestModel});
}

class UserStatusChangeEvent extends BulkUploadEvent {
  final UserStatusChangeRequestModel userStatusChangeRequestModel;
  final bool userStatus;
  UserStatusChangeEvent(
      {required this.userStatusChangeRequestModel, required this.userStatus});

  @override
  List<Object?> get props => [userStatus];
}

class UpdateUserDetailsEvent extends BulkUploadEvent {
  final UserDetailsUpdateRequestModel userStatusChangeRequestModel;
  UpdateUserDetailsEvent({required this.userStatusChangeRequestModel});
}

class BulkUserUploadEvent extends BulkUploadEvent {
  final BulkUploadRequestModel bulkUploadRequestModel;
  BulkUserUploadEvent({required this.bulkUploadRequestModel});
}

class GroupListEvent extends BulkUploadEvent {
  // List<TableDataModel> employees;
  // LoadDataEvent({required this.signInRequestModel});
}

class DropDownEvent extends BulkUploadEvent {
  final String item;
  DropDownEvent({required this.item});

  @override
  List<Object?> get props => [item];
}

class UserActionStatusChangeEvent extends BulkUploadEvent {
  final bool userStatus;
  UserActionStatusChangeEvent({required this.userStatus});

  @override
  List<Object?> get props => [userStatus];
}

class AlertDialogStatusEvent extends BulkUploadEvent {
  final bool alertDialogStatus;

  AlertDialogStatusEvent({required this.alertDialogStatus});

  @override
  List<Object?> get props => [alertDialogStatus];
}
