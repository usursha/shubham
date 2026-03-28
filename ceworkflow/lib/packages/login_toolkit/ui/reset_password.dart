import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:ceworkflow/packages/login_toolkit/res/size.dart';
import 'package:ceworkflow/packages/login_toolkit/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class ResetPasswordScreen extends StatefulWidget {
  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _newPasswordController = TextEditingController();
  TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  bool hasUppercase  = false;
  bool hasDigits = false;
  bool has8Digits = false;
  bool hasLowercase = false;
  bool hasSpecialCharacters = false;

  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }


  // Password validation function
  bool isPasswordCompliant(String password)
  {
    var character='';
    var i=0;
    if (!password.isEmpty) {
      // Check if valid special characters are present
      hasSpecialCharacters = password.contains(new RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
      while (i < password.length){
        character = password.substring(i,i+1);

        if(password.length == 8)
          {
            has8Digits = true;
          }

        if (isDigit(character , 0)){
          hasDigits=true;
        }else{

          if (character == character.toUpperCase()) {
            hasUppercase=true;
          }
          if (character == character.toLowerCase()){
            hasLowercase=true;
          }
        }
        i++;
      }
    }
    setState(() {

    });
    return hasDigits & hasUppercase & hasLowercase & hasSpecialCharacters & has8Digits;
  }

  bool isDigit(String s, int idx) =>
      "0".compareTo(s[idx]) <= 0 && "9".compareTo(s[idx]) >= 0;

  @override
  Widget build(BuildContext context) {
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
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Container(
              padding: EdgeInsets.only(left: 18, right: 18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Create a new password',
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
                    'Your new password must be different from your previous ones.',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: AppSize.fw400,
                        color: AppColor.greyLightColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'To create a Strong Password: It should be at least 8 characters long, containing upper and lower case letters, numbers, and special symbols. Remember, passwords are case-sensitive.',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: AppSize.fw400,
                        color: AppColor.greyLightColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    'New Password',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Container(
                    // height: 50,
                    // decoration: BoxDecoration(
                    //   color: Color(0XFFF2F2F2),
                    //   borderRadius: BorderRadius.all(Radius.circular(10)),
                    //   // border: Border.all(color: Colors.blueAccent)
                    // ),
                    child: TextFormField(
                      controller: _newPasswordController,
                      obscureText: _obscureNewPassword,
                      decoration: InputDecoration(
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
                        prefixIcon: Image(
                          image: Svg(
                            'assets/images/login/key.svg',
                          ),height: 20,width: 20,
                        ),
                        suffixIcon: InkWell(
                          child: Image(image: _obscureNewPassword!
                              ? Svg(
                            'assets/images/login/eye.svg',
                          ) : Svg(
                            'assets/images/login/close_eye.svg',
                          ),height: 20,width: 20,),
                          onTap: () {
                            setState(() {
                              _obscureNewPassword = !_obscureNewPassword;
                            });
                          },
                        ),
                        hintText: "Enter password here",
                        hintStyle: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFFB3B3B3),
                          ),
                        ),
                      ),
                      onChanged: (password)
                      {
                        isPasswordCompliant(password);
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter the new password';
                        } else if(!isPasswordCompliant(value)){
                          return "The password does not meet the specified requirements.";
                        // }else if (value.length < 6) {
                        //   return 'Password must be at least 6 characters long';
                        }
                        // You can add more complex validation for passwords here
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Please use at least',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  has8Digits ? Icons.check_circle_outline : Icons.circle_outlined,
                                  size: 16,
                                  color: AppColor.greyLightColor,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  '8 Characters',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: AppColor.greyLightColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  hasSpecialCharacters ? Icons.check_circle_outline : Icons.circle_outlined,
                                  size: 16,
                                  color: AppColor.greyLightColor,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  '1 Special Character',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: AppColor.greyLightColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  hasDigits ? Icons.check_circle_outline : Icons.circle_outlined,
                                  size: 16,
                                  color: AppColor.greyLightColor,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  '1 Number',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: AppColor.greyLightColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  hasUppercase ? Icons.check_circle_outline : Icons.circle_outlined,
                                  size: 16,
                                  color: AppColor.greyLightColor,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  '1 Upper Case Letter',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: AppColor.greyLightColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  hasLowercase ? Icons.check_circle_outline : Icons.circle_outlined,
                                  size: 16,
                                  color: AppColor.greyLightColor,
                                ),
                                SizedBox(width: 8.0),
                                Text(
                                  '1 Lower Case Letter',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: AppColor.greyLightColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Confirm New Password',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Container(
                    // height: 50,
                    // decoration: BoxDecoration(
                    //   color: Color(0XFFF2F2F2),
                    //   borderRadius: BorderRadius.all(Radius.circular(10)),
                    //   // border: Border.all(color: Colors.blueAccent)
                    // ),
                    child: TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      decoration: InputDecoration(
                        hintText: "Enter password here",
                        hintStyle: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFFB3B3B3),
                          ),
                        ),
                        prefixIcon: Image(
                          image: Svg(
                            'assets/images/login/key.svg',
                          ),height: 20,width: 20,
                        ),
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
                        suffixIcon: InkWell(
                          child: Image(image: _obscureConfirmPassword!
                              ? Svg(
                            'assets/images/login/eye.svg',
                          ) : Svg(
                            'assets/images/login/close_eye.svg',
                          ),height: 20,width: 20,),
                          onTap: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please confirm the password';
                        } else if (value != _newPasswordController.text) {
                          return 'Password doesn’t match';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text('Change Password'),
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
                              // Process the passwords
                              // For now, let's just print them

                              DialogUtils.showCustomLoginDialog(
                                context,
                                iconName: "green_tick",
                                showHome: false,
                                buttonName: "Login Now",
                                onPressedHome: () {},
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                                title:
                                "Your new password has been saved successfully.",
                                subtitle: "",
                              );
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
      ),
    );
  }
}
