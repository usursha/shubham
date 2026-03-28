import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_status_change_request_model.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../bloc/bluk_upload_state.dart';
import '../bloc/bulk_upload_bloc.dart';
import '../bloc/bulk_upload_event.dart';
import '../pages/bulk_upload.dart';

class ToggleSwitchWidget extends StatelessWidget {
  final String userName;
  bool toggle;
  BuildContext mainContext;
  ToggleSwitchWidget(
      {super.key,
      required this.toggle,
      required this.userName,
      required this.mainContext});

  @override
  Widget build(BuildContext buildContext) {
    return BlocConsumer<BulkUploadBloc, BulkUploadState>(
        listenWhen: (previous, current) {
      print("${current.fetchData}");
      if (current.userStatus != previous.userStatus) {
        return true;
      }
      return false;
    }, listener: (context, state) async {
      print("state.fetchData ${state.fetchData}");
      Navigator.pop(context, "sachin");
    }, builder: (context, state) {
      if (state.changeUserActivationStatus.isLoading) {
        return const Center(child: SmallCircularLoader());
      } else if (state.changeUserActivationStatus.isError) {
        return Center(child: Text(state.errorMsg));
      } else if (state.changeUserActivationStatus.isSuccess) {
        Navigator.pop(context);
        Navigator.of(context).pop("sachin activation");
      } else if (state.changeUserActivationStatus.isInitial) {
        print(
            "l123 ${navState!.context.watch<BulkUploadBloc>().state.userStatus!}");
        return SizedBox(
          height: MediaQuery.of(buildContext).size.height * 0.25,
          child: Column(
            children: [
              Text(
                userName,
                style: TextStyleWrapper.textStyle200(),
              ),
              Switch(
                  value: context.read<BulkUploadBloc>().state.userStatus!,
                  onChanged: (bool e) async {
                    //navState!.context.read<BulkUploadBloc>().add(UserActionStatusChangeEvent(userStatus: !navState!.context.read<BulkUploadBloc>().state.userStatus!));
                    context.read<BulkUploadBloc>().add(UserStatusChangeEvent(
                        userStatusChangeRequestModel:
                            UserStatusChangeRequestModel(username: userName),
                        userStatus:
                            !context.read<BulkUploadBloc>().state.userStatus!));

                    // Navigator.pop(context);
                    // Navigator.pop(context);
                    // await Future.delayed(const Duration(seconds: 1),(){
                    //   print("djbooby");
                    //   navState!.context.read<BulkUploadBloc>().add(LoadDataEvent());
                    //   Navigator.pop(context);
                    //  });
                  })
            ],
          ),
        );
      }
      return const SizedBox();
    });
  }
}

Widget toggleSwitchWidget(
    {required bool toggle,
    required String userName,
    required BuildContext mainContext}) {
  return BlocConsumer<BulkUploadBloc, BulkUploadState>(
      listenWhen: (previous, current) {
    print("${current.fetchData}");
    if (current.userStatus != previous.userStatus) {
      return true;
    }
    return false;
  }, listener: (context, state) async {
    print("state.fetchData ${state.fetchData}");
    Navigator.pop(context, "sachin");
  }, builder: (context, state) {
    if (state.changeUserActivationStatus.isLoading) {
      return const Center(child: SmallCircularLoader());
    } else if (state.changeUserActivationStatus.isError) {
      return Center(child: Text(state.errorMsg));
    } else if (state.changeUserActivationStatus.isSuccess) {
      Navigator.pop(context);
      Navigator.of(context).pop("sachin activation");
    } else if (state.changeUserActivationStatus.isInitial) {
      print(
          "l123 ${navState!.context.watch<BulkUploadBloc>().state.userStatus!}");
      return SizedBox(
        height: MediaQuery.of(navState!.context).size.height * 0.25,
        child: Column(
          children: [
            Text(
              userName,
              style: TextStyleWrapper.textStyle200(),
            ),
            Switch(
                value: context.read<BulkUploadBloc>().state.userStatus!,
                onChanged: (bool e) async {
                  //navState!.context.read<BulkUploadBloc>().add(UserActionStatusChangeEvent(userStatus: !navState!.context.read<BulkUploadBloc>().state.userStatus!));
                  context.read<BulkUploadBloc>().add(UserStatusChangeEvent(
                      userStatusChangeRequestModel:
                          UserStatusChangeRequestModel(username: userName),
                      userStatus:
                          !context.read<BulkUploadBloc>().state.userStatus!));

                  // Navigator.pop(context);
                  // Navigator.pop(context);
                  // await Future.delayed(const Duration(seconds: 1),(){
                  //   print("djbooby");
                  //   navState!.context.read<BulkUploadBloc>().add(LoadDataEvent());
                  //   Navigator.pop(context);
                  //  });
                })
          ],
        ),
      );
    }
    return const SizedBox();
  });
}
