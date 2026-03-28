import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:ceworkflow/packages/login_toolkit/res/size.dart';
import 'package:ceworkflow/packages/login_toolkit/ui/otp_verification.dart';
import 'package:ceworkflow/packages/login_toolkit/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../app/models/telemetry/telemetry_model.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  @override
  _ForgotPasswordScreentate createState() => _ForgotPasswordScreentate();
}

class _ForgotPasswordScreentate extends ConsumerState<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _mobileController = TextEditingController();
  TextEditingController _employeeCodeController = TextEditingController();

  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
    getUserData();
  }

  getUserData() async
  {
    String user = await SharedPrefUtils.getString("remember_user") ?? "";
    bool isRemember = await SharedPrefUtils.getBool("remember") ?? false;
    if(isRemember)
    {
      setState(() {
        _usernameController.text = user;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: ()
            {
              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                  screen: "Forgot password Screen",
                  action: "Tapped on Screen back button"
              ));
              Navigator.pop(context);
            },
            child: Image(image: Svg("assets/images/login/ios_back_icon.svg"))),
      ),
      body: SingleChildScrollView(
        child: GestureDetector(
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

                  const SizedBox(height: 15,),

                  Text(
                    'Forgot Password?',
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
                    'Please provide the following information to receive instructions for resetting your password.',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: AppSize.fw400,
                        color: AppColor.greyLightColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    'User Name',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 5.0),
                  Container(
                    // height: 50,
                    //  alignment: Alignment.center,
                    //  decoration: BoxDecoration(
                    //     color: Color(0XFFF2F2F2),
                    //     borderRadius: BorderRadius.all(Radius.circular(10)),
                    //       border: Border.all(color: Color(0XFFB3B3B3))
                    //
                    //       ),
                    child: TextFormField(
                      controller: _usernameController,
                      onTap: (){
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Forgot password Screen",
                            action: "Tapped on UserName SearchBar"
                        ));
                      },
                      onChanged: (value){
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Forgot password Screen",
                            action: "Tapped on UserName SearchBar with text $value"
                        ));
                      },
                      decoration: InputDecoration(
                        prefixIcon: Image(image: Svg("assets/images/login/user_icon.svg"),height: 20,width: 20,),
                       // border: InputBorder.none,
                          fillColor: Color(0XFFF2F2F2),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XFFB3B3B3)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XFFB3B3B3)),
                          ),
                          border: new OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(),
                          ),
                        hintText: "Enter username here"
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter your username';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    'User Mobile Number',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 5.0),
                  Container(
                    // height: 50,
                    //  decoration: BoxDecoration(
                    //     color: Color(0XFFF2F2F2),
                    //     borderRadius: BorderRadius.all(Radius.circular(10)),
                    //       border: Border.all(color: Color(0XFFB3B3B3))
                    //       ),
                    
                    child: TextFormField(
                      controller: _mobileController,
                      keyboardType: TextInputType.phone,
                      onTap: (){
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Forgot password Screen",
                            action: "Tapped on User Mobile Number SearchBar"
                        ));
                      },
                      onChanged: (value){
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Forgot password Screen",
                            action: "Tapped on User Mobile Number SearchBar with text $value"
                        ));
                      },
                      decoration: InputDecoration(
                          prefixIcon: Image(image: Svg("assets/images/login/phone_icon.svg"),height: 20,width: 20,),
                          fillColor: Color(0XFFF2F2F2),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XFFB3B3B3)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XFFB3B3B3)),
                          ),
                          border: new OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(),
                          ),
                          hintText: "Enter Mobile number here"
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter your mobile number';
                        }
                        // You can add more complex validation for mobile numbers here
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    'Employee Code',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 5.0),
                  Container(
                    // height: 50,
                    //  decoration: BoxDecoration(
                        // color: Color(0XFFF2F2F2),
                        // borderRadius: BorderRadius.all(Radius.circular(10)),
                        //   border: Border.all(color: Color(0XFFB3B3B3))

                          // ),
                    child: TextFormField(
                      controller: _employeeCodeController,
                      onTap: (){
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Forgot password Screen",
                            action: "Tapped on Employee Code SearchBar"
                        ));
                      },
                      onChanged: (value){
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Forgot password Screen",
                            action: "Tapped on Employee Code SearchBar with input $value"
                        ));
                      },
                      decoration: InputDecoration(
                          prefixIcon: Image(image: Svg("assets/images/login/id_card_icon.svg"),height: 20,width: 20,),
                       // border: InputBorder.none,
                          fillColor: Color(0XFFF2F2F2),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XFFB3B3B3)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XFFB3B3B3)),
                          ),
                          border: new OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(10.0),
                            borderSide: new BorderSide(color: Color(0XB3B3B3)),
                          ),
                          hintText: "Enter employee code here"
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter your employee code';
                        }
                        // You can add more complex validation for employee codes here
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: Text('Submit'),
                          ),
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
                            if (_formKey.currentState!.validate()) {
                              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                  screen: "Forgot password Screen",
                                  action: "Tapped on Submit button with validation"
                              ));
                              // Process the data
                              // For now, let's just print it

                              DialogUtils.showCustomLoginDialog(
                                context,
                                iconName: "green_tick",
                                showHome: false,
                                buttonName: "Okay",
                                onPressedHome: () {},
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              OtpVerificationScreen()));
                                },
                                title: "Submission Confirmed.",
                                subtitle:
                                    "An OTP will be sent shortly registered mobile number. Please use it to set up your new password.",
                              );
                            }else{
                              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                  screen: "Forgot password Screen",
                                  action: "Tapped on Submit button withOut validation"
                              ));
                            }
        
                            // DialogUtils.showCustomLoginDialog(
                            //   context,
                            //   iconName: "green_tick",
                            //   showHome: false,
                            //   buttonName: "Okay",
                            //   onPressedHome: () {},
                            //   onPressed: () {
                            //     Navigator.pop(context);
                            //     Navigator.push(
                            //         context,
                            //         MaterialPageRoute(
                            //             builder: (context) =>
                            //                 OtpVerificationScreen()));
                            //   },
                            //   title:
                            //       "Your password reset request has been sent to your reporting manager successfully.",
                            //   subtitle:
                            //       "An OTP will be sent to you soon. Use it to create a new password.",
                            // );
        
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //         builder: (context) => OtpVerificationScreen()));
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
      ),
    );
  }
}
