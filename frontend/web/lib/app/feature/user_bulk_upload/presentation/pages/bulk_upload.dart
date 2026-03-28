import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/bulk_upload_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bluk_upload_state.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_bloc.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_event.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/widgets/common_button.dart';

import '../../../../../commons/download_file/download_file.dart';
import '../widgets/table_data_list_widget.dart';
import '../widgets/user_creation_form_widget.dart';

class BulkUpload extends StatelessWidget {
  static const String route = '/bulk_upload';
  const BulkUpload({super.key});

  @override
  Widget build(BuildContext buildContext) {
    return ResponsiveSizer(
        context: buildContext,
        builder: (context, orientation, screenType) {
          return BlocProvider(
            create: (BuildContext context) => BulkUploadBloc(
                userListUseCase: serviceLocator(),
                changePasswordUseCase: serviceLocator(),
                useCreationUseCase: serviceLocator(),
                userStatusChangeUseCase: serviceLocator(),
                updateUserDetailsUseCase: serviceLocator(),
                groupListUseCase: serviceLocator(),
                bulkUploadUseCase: serviceLocator())
              ..add(LoadDataEvent())
              ..add(GroupListEvent()),
            child: BlocConsumer<BulkUploadBloc, BulkUploadState>(
                // buildWhen: (previous, current){
                //   if(previous.fetchData == current.fetchData){
                //     return false;
                //   }
                //   return true;
                // },
                // listenWhen: (previous,current){
                //   if(previous.fetchData == current.fetchData){
                //     return false;
                //   }
                //   return true;
                // },
                listener: (context, state) {
              // print("state.changeUserActivationStatus.isSuccess ${state.changeUserActivationStatus.isSuccess}");
              // if(state.userCreationStatus.isSuccess){
              //   print("halala");
              //   context.read<BulkUploadBloc>().add(LoadDataEvent());
              // }
            }, builder: (context, state) {
              if (state.status.isLoading) {
                return const Center(child: SmallCircularLoader());
              } else if (state.status.isError) {
                return Center(child: Text(state.errorMsg));
              } else if (state.status.isSuccess) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 5.h,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BlocBuilder<BulkUploadBloc, BulkUploadState>(
                            builder: (context, state) {
                          if (state.bulkUserUploadStatus.isLoading) {
                            return const Center(child: SmallCircularLoader());
                          } else if (state.bulkUserUploadStatus.isError) {
                            return Center(child: Text(state.errorMsg));
                          } else if (state.bulkUserUploadStatus.isError) {
                            if (state.bulkUserUploadEntity?.data != null ||
                                state.bulkUserUploadEntity?.data != "") {
                              DownloadFileFromResponse().downLoadFile(
                                  base64Data: state.bulkUserUploadEntity!.data,
                                  extension: 'bulk_upload_users.xlsx');
                            }
                          } else if (state.bulkUserUploadStatus.isSuccess ||
                              state.bulkUserUploadStatus.isInitial) {
                            return CommonButton(
                                text: "Bulk Upload",
                                buttonColor: AppColor.redColor,
                                onTap: () async {
                                  try {
                                    // Open the file picker dialog
                                    FilePickerResult? result =
                                        await FilePicker.platform.pickFiles(
                                            // Allow multiple files to be picked
                                            allowMultiple: false,
                                            // Set the type of files you want to pick (optional)
                                            type: FileType.custom,
                                            allowedExtensions: [
                                          'xlsx'
                                        ] // You can specify FileType.custom and provide a list of extensions
                                            );

                                    // Check if a file was selected
                                    if (result != null) {
                                      // Get the selected file

                                      final file = result.files.first.bytes;
                                      //  Uint8List bytes = Uint8List.fromList(file!);
                                      String base64StringFile =
                                          base64Encode(file!);
                                      final name = result.files.first.name;
                                      // final platformFile = await File(name).writeAsBytes(file as List<int>);

                                      if (file != null) {
                                        context.read<BulkUploadBloc>().add(
                                            BulkUserUploadEvent(
                                                bulkUploadRequestModel:
                                                    BulkUploadRequestModel(
                                                        file: base64StringFile,
                                                        fileName: name)));
                                      }
                                      //
                                      // if(state.bulkUserUploadEntity?.data != null || state.bulkUserUploadEntity?.data != ""){
                                      //     await DownloadFileFromResponse().downLoadFile(base64Data: state.bulkUserUploadEntity!.data,extension: 'bulk_upload_users.xlsx');
                                      // }

                                      // Use the file path and name
                                      print(
                                          'base64StringFile ${base64StringFile}');
                                      print('Selected path: ${name}');
                                      print(
                                          "state.bulkUserUploadEntity?.data ${state.bulkUserUploadEntity?.data}");
                                      // print('File path: ${platformFile}');
                                      // You can perform further operations with the file here
                                    } else {
                                      // User canceled the picker
                                      print('No file selected');
                                    }
                                  } catch (e) {
                                    // Handle any errors that might occur
                                    print('Error picking file: $e');
                                  }
                                });
                          }
                          return SizedBox();
                        }),
                        SizedBox(
                          width: 4.w,
                        ),
                        CommonButton(
                            text: "Add New",
                            buttonColor: AppColor.redColor,
                            onTap: () async {
                              //context.read<BulkUploadBloc>().add(LoadDataEvent());
                              // final result = await AddNewUserAlertDialog().showAlertDialog(listElement: state.groupListStatus.isSuccess ? context.read<BulkUploadBloc>().state.groupListEntity?.listElement ?? [] : []
                              //   // context.read<BulkUploadState>().groupListEntity?.listElement ?? [],
                              //   , buildContextMain: buildContext
                              //    );
                              // print("add new result ${result}");
                              // if(result != null && result != ""){
                              //   context.read<BulkUploadBloc>().add(LoadDataEvent());
                              // }
                              String? result = await showDialog<String>(
                                context: buildContext,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    elevation: 10,
                                    title: Container(),
                                    //Text("Invalid credentials"),
                                    content: UserCreationFormWidget(
                                      listElement:
                                          state.groupListStatus.isSuccess
                                              ? context
                                                      .read<BulkUploadBloc>()
                                                      .state
                                                      .groupListEntity
                                                      ?.listElement ??
                                                  []
                                              : [],
                                      buildContextMain: context,
                                    ),
                                    //AlertDialogContent( userNameController: navState!.context.read<BulkUploadBloc>().state.userNameController,passwordController: navState!.context.read<BulkUploadBloc>().state.passwordController,),
                                    actions: [
                                      // TextButton(
                                      // child: Text("OK"),
                                      // onPressed: () {
                                      // //print("before change password tap ${state.userNameController!.text} ${state.passwordController!.text}");
                                      // navState!.context.read<BulkUploadBloc>().add(ChangePasswordEvent(changePasswordRequestModel: ChangePasswordRequestModel(username: navState!.context.read<BulkUploadBloc>().state.userNameController.value.text, password: navState!.context.read<BulkUploadBloc>().state.passwordController.value.text)));
                                      // print("after change password tap");
                                      // Navigator.pop(navState!.context);
                                      // }
                                      // ),
                                    ],
                                  );
                                },
                              );
                              if (result == "sachin data") {
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  // This callback will be called after the current frame is drawn
                                  context
                                      .read<BulkUploadBloc>()
                                      .add(LoadDataEvent());
                                });
                              }
                              result = "";
                              //     .then((value) => {
                              //   WidgetsBinding.instance.addPostFrameCallback((_) {
                              //     // This callback will be called after the current frame is drawn
                              //     // if(state.status.isSuccess){
                              //     //   Navigator.of(context).pop();
                              //     // }
                              //     context.read<BulkUploadBloc>().add(LoadDataEvent());
                              //   })
                              //   // print("user value ${value.toString()}")
                              // }
                            }),
                      ],
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Container(
                        color: Colors.white,
                        // width: MediaQuery.of(buildContext).size.width*0.75,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        height: MediaQuery.of(buildContext).size.height * 0.75,
                        child: TableDataListWidget(
                          employeeDataSource: state.employeeDataSource!,
                          context: buildContext,
                          listElement: [],
                          mainContext: context,
                        ))
                  ],
                );
              }
              return const SizedBox();
            }),
          );
        });
  }
}
