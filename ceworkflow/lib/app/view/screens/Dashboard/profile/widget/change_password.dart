import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  TextEditingController newTEC = TextEditingController();
  TextEditingController oldTEC = TextEditingController();
  TextEditingController comTEC = TextEditingController();

  void _showErrorMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFF2F2F2),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Change Password',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
            child: Column(
              children: [
                
                AppVersionWidget(),
                SizedBox(
                  height: 7,
                ),
                Card(
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(15),
                        ),
                        color: Colors.white),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 15, right: 15, bottom: 15, top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            'Old Password',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0XFF737373),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey)),
                            child: TextField(
                              controller: oldTEC,
                              onTap: (){
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Password Screen",
                                    action: "Taped on Enter Old Password TextField"
                                ));
                              },
                              onChanged: (value){
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Password Screen",
                                    action: "Taped on Enter Old Password TextField and entered old password $value"
                                ));
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.only(
                                    left: 15, right: 15, top: 8, bottom: 8),
                                hintText: 'Enter old password',
                                hintStyle: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0XFF737373),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          Text(
                            'New Password',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0XFF737373),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey)),
                            child: TextField(
                              controller: newTEC,
                              onTap: (){
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Password Screen",
                                    action: "Taped on Enter New Password TextField"
                                ));
                              },
                              onChanged: (value){
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Password Screen",
                                    action: "Taped on Enter New Password TextField and entered new password $value"
                                ));
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.only(
                                    left: 15, right: 15, top: 8, bottom: 8),
                                hintText: 'Enter new password',
                                hintStyle: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0XFF737373),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          Text(
                            'Confirm New Password',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0XFF737373),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey)),
                            child: TextField(
                              controller: comTEC,
                              onTap: (){
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Password Screen",
                                    action: "Taped on Confirm New Password TextField"
                                ));
                              },
                              onChanged: (value){
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Password Screen",
                                    action: "Taped on Enter Confirmed New Password TextField and entered Confirmed new password $value"
                                ));
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.only(
                                    left: 15, right: 15, top: 8, bottom: 8),
                                hintText: 'Enter Confirm new password',
                                hintStyle: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0XFF737373),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  child: ref.watch(profileController).isLoading
                                      ? SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                          ))
                                      : Text('Submit'),
                                  style: OutlinedButton.styleFrom(
                                      side: BorderSide(
                                        width: 1.0,
                                        color: Color(0XFFFF0026),
                                        style: BorderStyle.solid,
                                      ),
                                      foregroundColor: Colors.white,
                                      backgroundColor: Color(0XFFFF0026),
                                      textStyle: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: AppSize.fw600,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10)))),
                                  onPressed: () async {
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "Change Password Screen",
                                        action: "Taped on Submit Button"
                                    ));
                                    String oldPassword = oldTEC.text;
                                    String newPassword = newTEC.text;
                                    String comPassword = comTEC.text;

                                    if (oldPassword.isEmpty) {
                                      _showErrorMessage(context,
                                          "Old Password fields cannot be empty");
                                      return;
                                    }

                                    if (newPassword.isEmpty ||
                                        comPassword.isEmpty) {
                                      _showErrorMessage(context,
                                          "New Password or Confirm Password fields cannot be empty");
                                      return;
                                    }

                                    if (newPassword != comPassword) {
                                      _showErrorMessage(context,
                                          "New Password and Confirm Password do not match");
                                      return;
                                    }
                                    ref.watch(profileController).isLoading =
                                        true;
                                    ref
                                        .watch(profileController)
                                        .notifyListeners();

                                    int? temp = await ref
                                        .read(profileController)
                                        .changePassword(
                                            oldPassword, newPassword);

                                    if (temp == 1) {
                                      DialogUtils.showChangePasswordSuccessDialog(
                                          NavigationService
                                              .navigatorKey.currentContext!,
                                          'Your new password has been saved successfully.',
                                          "", () {
                                        ref
                                            .read(appInitController)
                                            .logoutUser();
                                      });
                                      ref.watch(profileController).isLoading =
                                          false;
                                    } else {
                                      DialogUtils.showCustomError(
                                          NavigationService
                                              .navigatorKey.currentContext!,
                                          'There was an error while changing password ',
                                          '');

                                      ref.watch(profileController).isLoading =
                                          false;
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
