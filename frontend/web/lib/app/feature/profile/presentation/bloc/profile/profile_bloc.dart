import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/profile/domain/entities/profile_entity.dart';
import 'package:ops360/app/feature/profile/domain/use_cases/profile_uc.dart';
import 'package:ops360/app/feature/profile/domain/usecases/delete_profile_pic.dart';
import 'package:ops360/app/feature/profile/domain/usecases/upload_profile_pic.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileUc profileUc;
  final UploadProfilePicUseCase uploadProfilePic;
  final DeleteProfilePicUseCase deleteProfilePicUseCase;

  ProfileBloc({
    required this.profileUc,
    required this.uploadProfilePic,
    required this.deleteProfilePicUseCase,
  }) : super(const ProfileState(status: BlocStatus.initial)) {
    on<LoadProfileData>((loadDropdownData));
    on<UploadProfilePic>(_onUploadProfilePic);
    on<DeleteProfilePicture>(_onDeleteProfilePic);
  }

  void loadDropdownData(
    LoadProfileData event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await profileUc.call(params: UseCaseRequestModel());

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
            profileEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  FutureOr<void> _onUploadProfilePic(UploadProfilePic event, Emitter<ProfileState> emit) async {
    try {
      emit.call(state.copyWith(updateProfileStatus: BlocStatus.loading));

      var response = await uploadProfilePic.call(
        params: UseCaseRequestModel(
          body: {
            "mediaType": "image/png",
            "fileName": event.imageName,
            "base64String": base64Encode(event.image),
          },
        ),
      );

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            updateProfileStatus: BlocStatus.error,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            updateProfileStatus: BlocStatus.success,
          ));
        },
      );
    } catch (e) {
      state.copyWith(updateProfileStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  FutureOr<void> _onDeleteProfilePic(DeleteProfilePicture event, Emitter<ProfileState> emit) async {
    try {
      emit.call(state.copyWith(updateProfileStatus: BlocStatus.loading));

      var response = await deleteProfilePicUseCase.call(params: UseCaseRequestModel(body: event.imageId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            updateProfileStatus: BlocStatus.error,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            updateProfileStatus: BlocStatus.success,
          ));
        },
      );
    } catch (e) {
      state.copyWith(updateProfileStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
