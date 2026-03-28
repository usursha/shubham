import 'dart:async';

import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:ceworkflow/packages/login_toolkit/res/size.dart';
import 'package:ceworkflow/packages/login_toolkit/ui/reset_password.dart';
import 'package:ceworkflow/packages/login_toolkit/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationScreen extends StatefulWidget {
  @override
  _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController _otpController = TextEditingController();

  late Timer _timer;
  int _start = 30;

  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    startTimer();
    super.initState();
  }

  void startTimer() {
    _start = 30;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_start == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(),
      body: GestureDetector(
        onTap: () {
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus &&
              currentFocus.focusedChild != null) {
            currentFocus.focusedChild!.unfocus();
          }
        },
        child: Form(
          key: _formKey,
          child: Container(
            padding: EdgeInsets.only(left: 18, right: 18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Email Verification',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 28,
                      fontWeight: AppSize.fw700,
                      color: AppColor.blackColor,
                    ),
                  ),
                ),
                SizedBox(height: 18),
                Text(
                  // 'Please enter the 5 digit code that was sent to your Register mobile number.',
                  'Enter the OTP sent to your registered mobile number.',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: AppSize.fw400,
                      color: AppColor.greyLightColor,
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                Text(
                  'Enter OTP',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: AppColor.blackColor,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                PinCodeTextField(
                  appContext: context,
                  length: 5,
                  obscureText: false,
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(10),
                    fieldHeight: 55,
                    fieldWidth: size.width * 0.15,
                    disabledColor: Color(0XFFB3B3B3),
                    activeColor: Color(0XFFB3B3B3),
                    activeFillColor: Colors.white,
                    selectedColor: Color(0XFFB3B3B3),
                    inactiveColor: Color(0XFFB3B3B3)
                  ),
                  controller: _otpController,
                  onChanged: (value) {
                  },
                  onCompleted: (value) {
                  },
                ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _start != 0
                        ? Row(
                      children: [
                        Text(
                          "Time Remaining: ",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: AppSize.fw600,
                            color: AppColor.greyLightColor,
                          ),
                        ),
                        Text(
                          _start.toString() + "s",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: AppSize.fw600,
                            color: AppColor.redColor,
                          ),
                        ),
                      ],
                    )
                        : Row(
                          children: [
                            TextButton(
                                style: ButtonStyle(
                                  padding: MaterialStateProperty.all<EdgeInsets>(
                                      EdgeInsets.zero),
                                ),
                                child: Text(
                                  'Didn’t receive code?',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: AppSize.fw600,
                                    color: AppColor.greyLightColor,
                                  ),
                                ),
                                onPressed: () {}),
                          ],
                        ),
                    TextButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all<EdgeInsets>(
                              EdgeInsets.zero),
                        ),
                        child: Text(
                          'Resend Code',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: AppSize.fw600,
                            color: AppColor.redColor,
                          ),
                        ),
                        onPressed: () {
                          startTimer();
                        }),
                  ],
                ),
                SizedBox(height: 10.0),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        // style: ElevatedButton.styleFrom(
                        //   backgroundColor:
                        //       AppColor.redColor, // Background color
                        // ),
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
                                borderRadius:
                                BorderRadius.all(Radius.circular(10)))),
                        onPressed: () {
                          DialogUtils.showCustomLoginDialog(
                            context,
                            iconName: "green_tick",
                            showHome: false,
                            buttonName: "Create a new password",
                            onPressedHome: () {},
                            onPressed: () {
                              Navigator.pop(context);

                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          ResetPasswordScreen()));
                            },
                            title:
                                "Your account has been verified successfully",
                            subtitle: "",
                          );

                          // // Validate the OTP
                          // if (_otpController.text.length == 5) {
                          //   // You can implement OTP validation logic here
                          // } else {
                          // }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 20),
                          child: Text(
                            'Verify',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
