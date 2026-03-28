import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart'
    as grst;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_event.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../../../../Utils/navigation_service.dart';
import '../bloc/bluk_upload_state.dart';
import '../bloc/bulk_upload_bloc.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart'
    as grst;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_request_model.dart'
    as ucsModel;

class UserCreationFormWidget extends StatelessWidget {
  // final TextEditingController userNameController;
  // final TextEditingController firstNameController;
  // final TextEditingController lastNameController;
  // final TextEditingController groupNameController;
  // final TextEditingController mobileNumberController;
  // final TextEditingController emailController;

  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  final userNameController1 = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final groupNameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final emailController = TextEditingController();
  final BuildContext buildContextMain;
  ScrollController verticalScrollController =
      ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  final List<grst.ListElement> listElement;

  UserCreationFormWidget(
      {super.key, required this.listElement, required this.buildContextMain});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BulkUploadBloc, BulkUploadState>(

        // buildWhen: (current, previous){
        //   if(previous.userCreationEntity!.userCreationData.message != current.userCreationEntity!.userCreationData.message  && current.selectedGroupName != previous.selectedGroupName){
        //     return true;
        //   }
        //   return false;
        // },
        // listenWhen: (current, previous){
        //   if(previous.userCreationEntity!.userCreationData.message != current.userCreationEntity!.userCreationData.message  && current.selectedGroupName != previous.selectedGroupName){
        //     return true;
        //   }
        //   return false;
        // },
        // listener: (context, state){
        //   WidgetsBinding.instance.addPostFrameCallback((_) {
        //     // This callback will be called after the current frame is drawn
        //     if(state.status.isSuccess){
        //       Navigator.of(context).pop();
        //     }
        //   });
        //
        // },
        builder: (context, state) {
      if (state.userCreationStatus.isLoading) {
        return const Center(child: SmallCircularLoader());
      } else if (state.userCreationStatus.isError) {
        return Center(child: Text(state.errorMsg));
      } else if (state.userCreationStatus.isSuccess) {
        print("is success called");
        context
            .read<BulkUploadBloc>()
            .add(AlertDialogStatusEvent(alertDialogStatus: true));
        Navigator.of(context).pop("sachin data");
      } else if (state.userCreationStatus.isInitial) {
        return Container(
            width: 300,
            height: 300.h,
            child: RawScrollbar(
              controller: verticalScrollController,
              thumbVisibility: true,
              thumbColor: Colors.grey[500],
              child: Padding(
                padding: EdgeInsets.only(right: 1.w),
                child: SingleChildScrollView(
                  controller: verticalScrollController,
                  child: Column(
                    children: [
                      textFieldWidget(
                          textEditingController: userNameController,
                          hintText: "Enter User Name",
                          headerText: "UserName"),
                      textFieldWidget(
                          textEditingController: firstNameController,
                          hintText: "Enter First Name",
                          headerText: "FirstName"),
                      textFieldWidget(
                          textEditingController: lastNameController,
                          hintText: "Enter Last Name",
                          headerText: "LastName"),
                      textFieldWidget(
                          textEditingController: emailController,
                          hintText: "Enter Email",
                          headerText: "Email"),
                      SizedBox(
                        height: 5.h,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "GroupName",
                          style: TextStyleWrapper.controlHintTextStyle(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      DropdownWrapper<String>(
                          hintText: "Select Group Name",
                          width: 31.w,
                          items: context
                              .read<BulkUploadBloc>()
                              .getListFromData(listItem: listElement),
                          selectedItem: state.selectedGroupName,
                          onChanged: (e) {
                            context
                                .read<BulkUploadBloc>()
                                .add(DropDownEvent(item: e ?? ""));
                          },
                          itemLabelBuilder: (item) => item),
                      textFieldWidget(
                          textEditingController: mobileNumberController,
                          hintText: "Enter Mobile Number",
                          headerText: "Mobile Number"),
                      SizedBox(
                        height: 5.h,
                      ),
                      ButtonWrapper(
                          text: "Submit",
                          buttonColor: AppColor.redDarkColor,
                          onTap: () {
                            //navState!.context.read<BulkUploadBloc>().add(UserCreationEvent(userCreationRequestModel: ucsModel.UserCreationRequestModel(username: userNameController.value.text,firstName: firstNameController.value.text, lastName: lastNameController.value.text, email: emailController.value.text, groupName: context.watch<BulkUploadBloc>().state.selectedGroupName ?? "", mobile: mobileNumberController.value.text)));

                            navState!.context
                                .read<BulkUploadBloc>()
                                .addUserCreationModel(
                                    userName: userNameController.value.text,
                                    firstName: firstNameController.value.text,
                                    lastName: lastNameController.value.text,
                                    groupName: state.selectedGroupName ?? "",
                                    mobileNumber:
                                        mobileNumberController.value.text,
                                    email: emailController.value.text);
                          },
                          width: 200)
                    ],
                  ),
                ),
              ),
            ));
      }
      return SizedBox();
    });
  }

  onUserCreationTap() {
    List<UserCreationRequestModel> userCreationList = [];
  }

  Widget textFieldWidget(
      {required String hintText,
      required TextEditingController textEditingController,
      required String headerText}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 5.h),
        Text(
          headerText,
          style: TextStyleWrapper.controlHintTextStyle(),
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 1.h),
        // CustomTextFormField(hintText:hintText, controller: textEditingController)
        TextFieldWrapper(
          hintText: hintText,
          controller: textEditingController,
        )
      ],
    );
  }
}

class AddNewUserAlertDialog {
  showAlertDialog(
      {required List<grst.ListElement> listElement,
      required BuildContext buildContextMain}) {
// set up the button
    // Widget okButton =

// set up the AlertDialog
    // AlertDialog alert =
    showDialog<String>(
      context: navState!.context,
      builder: (BuildContext context) {
        return AlertDialog(
          elevation: 10,
          title: Container(),
          //Text("Invalid credentials"),
          content: UserCreationFormWidget(
            listElement: listElement,
            buildContextMain: buildContextMain,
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
    ).then((value) => {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            // This callback will be called after the current frame is drawn
            // if(state.status.isSuccess){
            //   Navigator.of(context).pop();
            // }
            navState!.context.read<BulkUploadBloc>().add(LoadDataEvent());
          })
          // print("user value ${value.toString()}")
        });
  }
}

/*
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/custom_button/custom_button.dart';
import 'package:flutter_framework/app/feature/custom_dropdown/custom_dropdown.dart';
import 'package:flutter_framework/app/feature/custom_text_form_field/custom_text_form_field.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart' as grst;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_event.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../../../../Utils/navigation_service.dart';
import '../bloc/bluk_upload_state.dart';
import '../bloc/bulk_upload_bloc.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart' as grst;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_request_model.dart' as ucsModel;


class UserCreationFormWidget extends StatelessWidget {
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  final userNameController1 = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final groupNameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final emailController = TextEditingController();
  final List<grst.ListElement> listElement;
  final BuildContext buildContextMain;
  ScrollController verticalScrollController  = ScrollController(initialScrollOffset: -1,keepScrollOffset: true);



  UserCreationFormWidget({super.key,required this.listElement, required this.buildContextMain});


  @override
  Widget build(BuildContext buildContext) {
    return BlocBuilder<BulkUploadBloc,BulkUploadState>(
        builder: (context,state) {
          // if(state.userCreationStatus.isLoading) {
          //   return const Center(child: SmallCircularLoader());
          // } else if(state.userCreationStatus.isError) {
          //   return Center(child: Text(state.errorMsg));
          // } else if(state.userCreationStatus.isSuccess) {
          //   // Navigator.pop(buildContext);
          //   // context.read<BulkUploadBloc>().add(LoadDataEvent());
          // }
          // else if(state.userCreationStatus.isInitial){
          //   print("is initial add new user");
          //   Container(
          //     width: 250,
          //     height: 300.h,
          //     child: Column(children: [
          //       textFieldWidget(textEditingController : userNameController, hintText: "Enter User Name",headerText: "UserName"),
          //       textFieldWidget(textEditingController : firstNameController, hintText: "Enter First Name", headerText: "LastName"),
          //       textFieldWidget(textEditingController : lastNameController, hintText: "Enter Last Name", headerText: "FirstName"),
          //       textFieldWidget(textEditingController : emailController, hintText: "Enter Email",headerText: "Email"),
          //       SizedBox(height: 5.h,),
          //       const Text("GroupName"),
          //       SizedBox(height: 1.h,),
          //       CustomDropdown<String>(
          //           hintText: "Select Group Name",
          //           width: 31.w, items: context.read<BulkUploadBloc>().getListFromData(listItem: listElement), selectedItem: state.selectedGroupName, onChanged: (e){
          //         context.read<BulkUploadBloc>().add(DropDownEvent(item: e ?? ""));
          //       }, itemLabelBuilder: (item) => item),
          //       textFieldWidget(textEditingController : mobileNumberController, hintText: "Enter Mobile Number",headerText: "Mobile Number"),
          //       SizedBox(height: 5.h,),
          //       CustomButton(text: "Submit", buttonColor: AppColor.redDarkColor, onTap: () {
          //
          //         context.read<BulkUploadBloc>().add(UserCreationEvent(userCreationRequestModel: ucsModel.UserCreationRequestModel(username: userNameController.value.text,firstName: firstNameController.value.text, lastName: lastNameController.value.text, email: emailController.value.text, groupName: context.watch<BulkUploadBloc>().state.selectedGroupName ?? "", mobile: mobileNumberController.value.text)));
          //
          //
          //         // navState!.context.read<BulkUploadBloc>()
          //         //     .addUserCreationModel(userName: userNameController.value.text, firstName: firstNameController.value.text, lastName: lastNameController.value.text,
          //         //     groupName: navState!.context.read<BulkUploadBloc>().state.selectedGroupName ?? "",
          //         //     mobileNumber: mobileNumberController.value.text, email: emailController.value.text);
          //       },width: 200)
          //     ],),
          //   );
          // }

          return Container(
            width: 300,
            height: 300.h,
            child: RawScrollbar(
              controller: verticalScrollController,
              thumbVisibility: true,
              thumbColor: Colors.grey[500],
              child: Padding(
                padding: EdgeInsets.only(right: 1.w),
                child: SingleChildScrollView(
                  controller: verticalScrollController,
                  child: Column(children: [
                    textFieldWidget(textEditingController : userNameController, hintText: "Enter User Name",headerText: "UserName"),
                    textFieldWidget(textEditingController : firstNameController, hintText: "Enter First Name", headerText: "FirstName"),
                    textFieldWidget(textEditingController : lastNameController, hintText: "Enter Last Name", headerText: "LastName"),
                    textFieldWidget(textEditingController : emailController, hintText: "Enter Email",headerText: "Email"),
                    SizedBox(height: 5.h,),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "GroupName",
                        style: TextStyleWrapper.controlHintTextStyle(),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 1.h,),
                    CustomDropdown<String>(
                        hintText: "Select Group Name",
                        width: 31.w, items: context.read<BulkUploadBloc>().getListFromData(listItem: listElement), selectedItem: state.selectedGroupName, onChanged: (e){
                      context.read<BulkUploadBloc>().add(DropDownEvent(item: e ?? ""));
                    }, itemLabelBuilder: (item) => item),
                    textFieldWidget(textEditingController : mobileNumberController, hintText: "Enter Mobile Number",headerText: "Mobile Number"),
                    SizedBox(height: 5.h,),
                    CustomButton(text: "Submit", buttonColor: AppColor.redDarkColor, onTap: () {

                      navState!.context.read<BulkUploadBloc>().add(UserCreationEvent(userCreationRequestModel: ucsModel.UserCreationRequestModel(username: userNameController.value.text,firstName: firstNameController.value.text, lastName: lastNameController.value.text, email: emailController.value.text, groupName: context.watch<BulkUploadBloc>().state.selectedGroupName ?? "", mobile: mobileNumberController.value.text)));


                      // navState!.context.read<BulkUploadBloc>()
                      //     .addUserCreationModel(userName: userNameController.value.text, firstName: firstNameController.value.text, lastName: lastNameController.value.text,
                      //     groupName: navState!.context.read<BulkUploadBloc>().state.selectedGroupName ?? "",
                      //     mobileNumber: mobileNumberController.value.text, email: emailController.value.text);
                    },width: 200)
                  ],),
                ),
              ),
            ),
          );

        }
    );
  }

  onUserCreationTap(){
    List<UserCreationRequestModel> userCreationList = [];
  }

  Widget textFieldWidget({required String hintText,required TextEditingController textEditingController, required String headerText}){
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      SizedBox(height: 5.h),
      Text(headerText, style: TextStyleWrapper.controlHintTextStyle(),
        overflow: TextOverflow.ellipsis,),
      SizedBox(height: 1.h),
      CustomTextFormField(hintText:hintText, controller: textEditingController)
    ],);
  }
}


class AddNewUserAlertDialog{
  showAlertDialog({required List<grst.ListElement> listElement, required BuildContext buildContextMain}) {
// set up the button
    // Widget okButton =

// set up the AlertDialog
    // AlertDialog alert =
    showDialog(
      context: navState!.context,
      builder: (BuildContext context) {
        return AlertDialog(
          elevation: 10,
          title: Container(),
          //Text("Invalid credentials"),
          content: UserCreationFormWidget(
              buildContextMain: buildContextMain,
            listElement: listElement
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
            // },
            // ),
          ],
        );
      },
    );
  }
}
 */
