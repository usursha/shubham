import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/chnage_password_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart' as grst;

import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_bloc.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/pages/bulk_upload.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/widgets/toggle_switch_widget.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../data/model/table_data_model.dart';
import '../../data/model/user_response_model.dart' as ussr;
import '../../domain/entity/user_list_entity.dart';
import '../bloc/bluk_upload_state.dart';
import '../bloc/bulk_upload_event.dart';

class TableDataListWidget extends StatelessWidget {
  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();

  final TableDataSource employeeDataSource;

  final BuildContext context;

  final List<grst.ListElement> listElement;

  final BuildContext mainContext;

  TableDataListWidget(
      {super.key,
      required this.employeeDataSource,
      required this.context,
      required this.listElement,
      required this.mainContext});

  @override
  Widget build(BuildContext context) {
    return SfDataGrid(
      autoExpandGroups: true,
      // defaultColumnWidth: 220,
      allowFiltering: true,
      allowColumnsResizing: true,
      key: _key,
      source: employeeDataSource,
      allowExpandCollapseGroup: true,
      allowMultiColumnSorting: true,
      // defaulnWidth: 200,
      allowSorting: true,
      columnResizeMode: ColumnResizeMode.onResize,
      columnWidthMode: ColumnWidthMode.fill,
      onCellTap: (DataGridCellDetails da) {
        print("onTapSachinCalled");
      },
      //columnSizer: ColumnSizer(),
      columns: <GridColumn>[
        gridColumn('User ID'),
        gridColumn('First Name'),
        gridColumn('Last Name'),
        gridColumn('Email'),
        gridColumn('Mobile Number'),
        gridColumn('Status'),
        gridColumn('Action')
      ],
    );
  }

  GridColumn gridColumn(String id) {
    return GridColumn(
        columnName: id,
        label: Container(
            //  padding: const EdgeInsets.all(16.0),
            alignment: Alignment.center,
            child: Text(
              id,
              style: TextStyleWrapper.textStyle200(
                fontSize: 12.5.sp,
              ),
            )));
  }
}

class TableDataSource extends DataGridSource {
  /// Creates the table data source class with required details.
  TableDataSource({required List<ussr.ListElement> employeeData}) {
    _employeeData = employeeData
        .map<DataGridRow>((ussr.ListElement e) => DataGridRow(cells: <DataGridCell>[
              DataGridCell<String>(columnName: 'User Id', value: e.id ?? ""),
              DataGridCell<String>(columnName: 'First Name', value: "${e.firstName} ${e.username}" ?? ""),
              DataGridCell<String>(columnName: 'Last Name', value: e.lastName ?? ""),
              DataGridCell<String>(columnName: 'Email', value: e.email ?? ""),
              DataGridCell<String>(
                  columnName: 'Mobile Number',
                  value: e.attributes != null && e.attributes!.mobile!.isNotEmpty ? e.attributes!.mobile!.first : ""),
              DataGridCell<String>(
                  columnName: 'Status', value: (e.enabled != null && (e.enabled ?? true)) ? "Enable" : "Disable"),
              DataGridCell<String>(
                  columnName: 'Action', value: "${e.username} ${getUserStatus(e.enabled ?? true)}" ?? ""),
            ]))
        .toList();
  }

  List<DataGridRow> _employeeData = <DataGridRow>[];

  @override
  List<DataGridRow> get rows => _employeeData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
        cells: row.getCells().map<Widget>((DataGridCell cell) {
      return Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8),
        child: cell.columnName == "Action"
            ? ButtonWrapper(
                text: "Action",
                buttonColor: AppColor.redColor,
                onTap: () {
                  //
                  // final result = await
                  showDialog<String>(
                    context: navState!.context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        elevation: 10,
                        title: Container(),
                        //Text("Invalid credentials"),
                        content: Container(
                            // height: MediaQuery.of(context).size.height*0.4,
                            // width: MediaQuery.of(context).size.width*0.4,
                            child: actionDialogContent(
                          onUserActionTap: () {
                            navState!.context.read<BulkUploadBloc>().state.userStatus =
                                userName(cell.value.toString()) == "Enable" ? true : false;
                            showDialog(
                              context: navState!.context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  elevation: 10,
                                  title: Container(),
                                  //Text("Invalid credentials"),
                                  content: toggleSwitchWidget(
                                    toggle: true,
                                    userName: firstName(cell.value.toString()),
                                    mainContext: navState!.context,
                                  ),
                                  actions: [
                                    TextButton(
                                      child: Text("OK"),
                                      onPressed: () {
                                        //navState!.context.read<BulkUploadBloc>().add(LoadDataEvent());
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ],
                                );
                              },
                            );

                            //ActionAlertDialog().showAlertDialog(data: firstName(cell.value.toString()), mainContext: navState!.context);
                            // print("result ${result}");
                            // if(result != null){
                            //   print("Hello");
                            //   Navigator.pop(context,"sachin");
                            // }
                          },
                          onUserCredentialsTap: () {
                            UserCredentialsChangeDialog().showAlertDialog(data: firstName(cell.value.toString()));
                          },
                        )),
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

                  //CustomAlertDialog().showAlertDialog(data: firstName(cell.value.toString()), userStatus: userName(cell.value.toString()), mainContext: navState!.context);

                  // if(result != null && result == "sachin activation"){
                  //   print("onBackPressedCalled");
                  //   navState!.context.read<BulkUploadBloc>().add(LoadDataEvent());
                  // }
                })
            : Container(
                constraints: const BoxConstraints(maxWidth: 150),
                alignment: Alignment.center,
                child: Text(
                  cell.columnName == "First Name" ? firstName(cell.value.toString()) : cell.value.toString(),
                  maxLines: 3,
                )),
      );
    }).toList());
  }

  String firstName(String? str) {
    return str != null && str.isNotEmpty ? str.substring(0, str.indexOf(" ")) : "";
  }

  String userName(String? str) {
    return str != null && str.isNotEmpty ? str.substring(str.indexOf(" "), str.length) : "";
  }

  String getUserStatus(bool isEnabled) {
    return (isEnabled != null && isEnabled!) ? "Enable" : "Disable";
  }
}

class CustomAlertDialog {
  showAlertDialog(
      {String message = "Please login with valid credentials",
      required String data,
      required String userStatus,
      required BuildContext mainContext}) {
    print("data ${data}");
    print("userStatus ${userStatus}");
    navState!.context.read<BulkUploadBloc>().state.userNameController.text = data;
    navState!.context.read<BulkUploadBloc>().state.passwordController.text = data;
    navState!.context.read<BulkUploadBloc>().state.userStatus = userStatus == "Enable" ? true : false;
    print(
        "navState!.context.read<BulkUploadBloc>().state.userStatus ${navState!.context.read<BulkUploadBloc>().state.userStatus}");

// show the dialog
    showDialog(
      context: navState!.context,
      builder: (BuildContext context) {
        return BlocBuilder<BulkUploadBloc, BulkUploadState>(builder: (context, state) {
          return AlertDialog(
            elevation: 10,
            title: Container(),
            //Text("Invalid credentials"),
            content: Container(
                // height: MediaQuery.of(context).size.height*0.4,
                // width: MediaQuery.of(context).size.width*0.4,
                child: ActionDialogContent(
              onUserActionTap: () async {
                final result = await ActionAlertDialog().showAlertDialog(data: data, mainContext: mainContext);
                print("result ${result}");
                if (result != null) {
                  print("Hello");
                  Navigator.pop(context, "sachin");
                }
              },
              onUserCredentialsTap: () {
                UserCredentialsChangeDialog().showAlertDialog(data: data);
              },
            )),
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
        });
      },
    );
  }
}

class ActionAlertDialog {
  showAlertDialog(
      {String message = "Please login with valid credentials",
      required String data,
      required BuildContext mainContext}) {
// show the dialog
    showDialog(
      context: navState!.context,
      builder: (BuildContext context) {
        return AlertDialog(
          elevation: 10,
          title: Container(),
          //Text("Invalid credentials"),
          content: ToggleSwitchWidget(
            toggle: true,
            userName: data,
            mainContext: mainContext,
          ),
          actions: [
            TextButton(
              child: Text("OK"),
              onPressed: () {
                //navState!.context.read<BulkUploadBloc>().add(LoadDataEvent());
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}

class UserCredentialsChangeDialog {
  showAlertDialog({String message = "Please login with valid credentials", required String data}) {
// set up the button
    // Widget okButton =

// set up the AlertDialog
    // AlertDialog alert =
    print("data ${data}");
    navState!.context.read<BulkUploadBloc>().state.userNameController.text = data;
    navState!.context.read<BulkUploadBloc>().state.passwordController.text = data;
    print(
        "navState!.context.read<BulkUploadBloc>().state.userNameController.text ${navState!.context.read<BulkUploadBloc>().state.userNameController.text}");

// show the dialog
    showDialog(
      context: navState!.context,
      builder: (BuildContext context) {
        return BlocBuilder<BulkUploadBloc, BulkUploadState>(builder: (context, state) {
          return AlertDialog(
            elevation: 10,
            title: Container(),
            //Text("Invalid credentials"),
            content: AlertDialogContent(
              userNameController: navState!.context.read<BulkUploadBloc>().state.userNameController,
              passwordController: navState!.context.read<BulkUploadBloc>().state.passwordController,
            ),
            actions: [
              TextButton(
                child: Text("OK"),
                onPressed: () {
                  //print("before change password tap ${state.userNameController!.text} ${state.passwordController!.text}");
                  print("after change password tap");
                  Navigator.pop(navState!.context);
                },
              ),
            ],
          );
        });
      },
    );
  }
}

class AlertDialogContent extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController userNameController;

  const AlertDialogContent({required this.userNameController, required this.passwordController});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("User Name"),
                SizedBox(
                  height: 5,
                ),
                TextFieldWrapper(
                  key: const Key("UserName"),
                  controller: userNameController,
                  hintText: "Enter User Name",
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Password"),
                SizedBox(
                  height: 5,
                ),
                TextFieldWrapper(
                  key: const Key("Password"),
                  controller: passwordController,
                  hintText: "Enter Password",
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            ButtonWrapper(
                width: MediaQuery.of(context).size.width * 0.15,
                text: "Submit",
                buttonColor: AppColor.redDarkColor,
                onTap: () {
                  navState!.context.read<BulkUploadBloc>().add(ChangePasswordEvent(
                      changePasswordRequestModel: ChangePasswordRequestModel(
                          username: navState!.context.read<BulkUploadBloc>().state.userNameController.value.text,
                          password: navState!.context.read<BulkUploadBloc>().state.passwordController.value.text)));
                })
          ],
        ));
  }
}

class ActionDialogContent extends StatelessWidget {
  final VoidCallback onUserCredentialsTap;
  final VoidCallback onUserActionTap;

  const ActionDialogContent({super.key, required this.onUserCredentialsTap, required this.onUserActionTap});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            ButtonWrapper(
              text: "Enable or disable user",
              buttonColor: AppColor.redDarkColor,
              onTap: () {
                onUserActionTap();
              },
              width: MediaQuery.of(context).size.width * 0.18,
            ),
            const SizedBox(
              height: 10,
            ),
            ButtonWrapper(
              text: "Change User Credentials",
              buttonColor: AppColor.redDarkColor,
              onTap: () {
                onUserCredentialsTap();
              },
              width: MediaQuery.of(context).size.width * 0.18,
            ),
            // const SizedBox(height: 10,),
            // CustomButton(text: "Back", buttonColor: AppColor.redDarkColor, onTap: (){onUserCredentialsTap();},width: MediaQuery.of(context).size.width*0.18,)
          ],
        ));
  }
}

Widget actionDialogContent({required VoidCallback onUserCredentialsTap, required VoidCallback onUserActionTap}) {
  return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          ButtonWrapper(
            text: "Enable or disable user",
            buttonColor: AppColor.redDarkColor,
            onTap: () {
              onUserActionTap();
            },
            width: MediaQuery.of(navState!.context).size.width * 0.18,
          ),
          const SizedBox(
            height: 10,
          ),
          ButtonWrapper(
            text: "Change User Credentials",
            buttonColor: AppColor.redDarkColor,
            onTap: () {
              onUserCredentialsTap();
            },
            width: MediaQuery.of(navState!.context).size.width * 0.18,
          ),
          // const SizedBox(height: 10,),
          // CustomButton(text: "Back", buttonColor: AppColor.redDarkColor, onTap: (){onUserCredentialsTap();},width: MediaQuery.of(context).size.width*0.18,)
        ],
      ));
}
