import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/card_wrapper/card_wrapper.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/profile/presentation/bloc/bloc/change_password_bloc.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/password_validator.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/t_otp_field.dart';

@RoutePage()
class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (context) =>
            ChangePasswordBloc(serviceLocator(), serviceLocator()),
        child: const __Body(),
      );
}

class __Body extends StatefulWidget {
  const __Body({super.key});

  @override
  State<__Body> createState() => ___BodyState();
}

class ___BodyState extends State<__Body> {
  String? userName;

  String? oldPassword;
  String? newPassword;
  String? confirmPassword;
  String? tOtp;

  bool obscureOldPassword = true;
  bool obscureNewPassword = true;
  bool obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      initData();
    });
  }

  bool isLoading = true;

  Future<void> initData() async {
    final name = await SharedPrefUtils.getString('userName') ?? "";
    print('name:: ${name}');
    setState(() {
      isLoading = false;
      userName = name;
    });
  }

  // Password validation rules
  bool _hasMinLength(String text) => text.length >= 8;

  bool _hasSpecialChar(String text) => RegExp(r'[!@#\$&\*\~]').hasMatch(text);

  bool _hasLowerCase(String text) => RegExp(r'[a-z]').hasMatch(text);

  bool _hasUpperCase(String text) => RegExp(r'[A-Z]').hasMatch(text);

  bool _hasNumber(String text) => RegExp(r'[0-9]').hasMatch(text);

  bool get isPasswordValid {
    if (newPassword == null) return false;
    return _hasMinLength(newPassword!) &&
        _hasSpecialChar(newPassword!) &&
        _hasLowerCase(newPassword!) &&
        _hasUpperCase(newPassword!) &&
        _hasNumber(newPassword!);
  }

  bool get isFormValid {
    return (oldPassword?.isNotEmpty == true) &&
        (newPassword?.isNotEmpty == true) &&
        (confirmPassword?.isNotEmpty == true) &&
        (tOtp?.isNotEmpty == true) &&
        isPasswordValid &&
        newPassword == confirmPassword; // must be verified first
  }

  bool get isVerificationFormValid {
    return (oldPassword?.isNotEmpty == true) && (tOtp?.isNotEmpty == true);
  }

  void validateFields() {
    setState(() {});
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> verifyOldPasswordAndTOTP() async {
    if (!isVerificationFormValid) {
      showSnackBar("Please fill in old password and TOTP");
      return;
    }

    context.read<ChangePasswordBloc>().add(
          ChangePasswordEvent.verifyPassword(
            useCaseRequestModel: UseCaseRequestModel(
              body: {
                "username": userName,
                "password": oldPassword,
                "token": tOtp,
              },
            ),
          ),
        );
  }

  Future<void> updatePassword() async {
    if (newPassword == null || newPassword!.isEmpty) {
      showSnackBar("New password is required");
      return;
    }
    if (!_hasMinLength(newPassword!)) {
      showSnackBar("New password must be at least 8 characters");
      return;
    }
    if (!_hasSpecialChar(newPassword!)) {
      showSnackBar("New password must contain a special character");
      return;
    }
    if (!_hasLowerCase(newPassword!)) {
      showSnackBar("New password must contain a lowercase letter");
      return;
    }
    if (!_hasUpperCase(newPassword!)) {
      showSnackBar("New password must contain an uppercase letter");
      return;
    }
    if (!_hasNumber(newPassword!)) {
      showSnackBar("New password must contain a number");
      return;
    }

    if (confirmPassword == null || confirmPassword!.isEmpty) {
      showSnackBar("Please confirm your new password");
      return;
    }
    if (newPassword != confirmPassword) {
      showSnackBar("Passwords do not match");
      return;
    }
    context.read<ChangePasswordBloc>().add(
          ChangePasswordEvent.updatePassword(
            useCaseRequestModel: UseCaseRequestModel(
              body: {
                "newPassword": confirmPassword,
                "confirmPassword": newPassword,
              },
            ),
          ),
        );
  }

  void resetForm() {
    setState(() {
      oldPassword = null;
      newPassword = null;
      confirmPassword = null;
      tOtp = null;
      obscureNewPassword = true;
      obscureConfirmPassword = true;
    });
    context
        .read<ChangePasswordBloc>()
        .add(const ChangePasswordEvent.resetState());
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, ori, sty) {
        return Scaffold(
          backgroundColor: ColorWrapper.controlBGColor,
          body: isLoading
              ? LoaderWrapper.circularLoader()
              : SingleChildScrollView(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.px),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Change Password",
                        style: TextStyleWrapper.textStyle600(
                          color: ColorWrapper.blackColor1,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "Enter a new password that meets the requirements below.",
                        style: TextStyleWrapper.textStyle400(
                          color: ColorWrapper.greyColorLight,
                          fontSize: 15,
                        ),
                      ),
                      const Gap(16),
                      BlocBuilder<ChangePasswordBloc, ChangePasswordState>(
                        builder: (context, state) {
                          final isVerified = state.verifyUser.isSuccess;
                          return CardWrapper(
                            width: 780.px,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Gap(6),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 346.px,
                                      child: TextFieldWrapper(
                                        headingText: 'User ID',
                                        isDisable: true,
                                        initialValue:
                                            userName ?? "Not Available",
                                        prefixIcon: 'assets/images/user.svg',
                                        fieldHeight: 40.px,
                                      ),
                                    ),
                                    Gap(16.px),
                                    if (!isVerified)
                                      SizedBox(
                                        width: 346.px,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            TextFieldWrapper(
                                              headingText: 'Old Password',
                                              hintText: 'Enter Password',
                                              prefixIcon:
                                                  "assets/images/key_icon.svg",
                                              fieldHeight: 40.px,
                                              obscureText: obscureNewPassword,
                                              onChanged: (val) {
                                                oldPassword = val;
                                                validateFields();
                                              },
                                              isDisable: isVerified,
                                              suffixWidget: IconButton(
                                                icon: Icon(
                                                  obscureNewPassword
                                                      ? Icons.visibility_off
                                                      : Icons.visibility,
                                                  color: Colors.grey,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    obscureNewPassword =
                                                        !obscureNewPassword;
                                                  });
                                                },
                                              ),
                                            ),
                                            const Gap(16),
                                            TOTPField(
                                              length: 6,
                                              label: "TOTP",
                                              keyboardType:
                                                  TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly,
                                              ],
                                              onChanged: (val) {
                                                tOtp = val;
                                                validateFields();
                                              },
                                              // isDisable: isVerified,
                                            ),
                                          ],
                                        ),
                                      )
                                    else
                                      // Component 2: New Password + Confirm Password
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 346.px,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                TextFieldWrapper(
                                                  headingText: 'New Password',
                                                  hintText: 'Enter Password',
                                                  prefixIcon:
                                                      "assets/images/key_icon.svg",
                                                  fieldHeight: 40.px,
                                                  obscureText:
                                                      obscureNewPassword,
                                                  onChanged: (val) {
                                                    newPassword = val;
                                                    validateFields();
                                                  },
                                                  suffixWidget: IconButton(
                                                    icon: Icon(
                                                      obscureNewPassword
                                                          ? Icons.visibility_off
                                                          : Icons.visibility,
                                                      color: Colors.grey,
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        obscureNewPassword =
                                                            !obscureNewPassword;
                                                      });
                                                    },
                                                  ),
                                                ),
                                                const Gap(16),
                                                TextFieldWrapper(
                                                  headingText:
                                                      'Re-Enter Password',
                                                  hintText: 'Enter Password',
                                                  prefixIcon:
                                                      "assets/images/key_icon.svg",
                                                  fieldHeight: 40.px,
                                                  obscureText:
                                                      obscureConfirmPassword,
                                                  onChanged: (val) {
                                                    confirmPassword = val;
                                                    validateFields();
                                                  },
                                                  suffixWidget: IconButton(
                                                    icon: Icon(
                                                      obscureConfirmPassword
                                                          ? Icons.visibility_off
                                                          : Icons.visibility,
                                                      color: Colors.grey,
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        obscureConfirmPassword =
                                                            !obscureConfirmPassword;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Gap(16),
                                          Expanded(
                                            child: PasswordValidator(
                                                password: newPassword ?? ''),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                                const Gap(32),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    OutlineButtonWrapper(
                                      onTap: resetForm,
                                      text: 'Reset',
                                    ),
                                    const Gap(16),
                                    if (!isVerified)
                                      BlocListener<ChangePasswordBloc,
                                          ChangePasswordState>(
                                        listener: (context, state) {
                                          if (state.verifyUser.isError) {
                                            DialogWrapper.display(
                                                context: context,
                                                submitButtonText: 'Okay',
                                                title: "Failed",
                                                subTitle:
                                                    "Failed to verify user details. Please try again later in sometimes.",
                                                messageType: MessageType.error,
                                                onSubmitClick: () {
                                                  // context
                                                  //     .read<
                                                  //         ChangePasswordBloc>()
                                                  //     .add(const ChangePasswordEvent
                                                  //         .resetState());
                                                },
                                                hideCancelButton: true,
                                                onCancelClick: () {});
                                          }
                                        },
                                        child: ButtonWrapper(
                                          onTap: verifyOldPasswordAndTOTP,
                                          isLoading: state.verifyUser.isLoading,
                                          text: 'Verify',
                                        ),
                                      )
                                    else
                                      BlocConsumer<ChangePasswordBloc,
                                          ChangePasswordState>(
                                        listener: (context, state) {
                                          if (state
                                              .updatePasswordUser.isSuccess) {
                                            DialogWrapper.display(
                                                context: context,
                                                title:
                                                    "Success Password Changed",
                                                subTitle:
                                                    "Password changed successfully. You will be logged out now for security. Please log in again.",
                                                messageType:
                                                    MessageType.success,
                                                submitButtonText: 'Okay',
                                                onSubmitClick: () {
                                                  resetForm();
                                                  context
                                                      .read<
                                                          ChangePasswordBloc>()
                                                      .add(
                                                          const ChangePasswordEvent
                                                              .resetState());
                                                },
                                                hideCancelButton: true,
                                                onCancelClick: () {});
                                          }
                                          if (state
                                              .updatePasswordUser.isError) {
                                            DialogWrapper.display(
                                                context: context,
                                                title: "Failed",
                                                submitButtonText: 'Okay',
                                                subTitle:
                                                    "Failed to update password. Please try again later in sometimes.",
                                                messageType: MessageType.error,
                                                onSubmitClick: () {
                                                  // context
                                                  //     .read<
                                                  //         ChangePasswordBloc>()
                                                  //     .add(const ChangePasswordEvent
                                                  //         .resetState());
                                                },
                                                hideCancelButton: true,
                                                onCancelClick: () {});
                                          }
                                        },
                                        builder: (context, state) {
                                          return ButtonWrapper(
                                            isLoading: state
                                                .updatePasswordUser.isLoading,
                                            onTap: updatePassword,
                                            text: 'Update',
                                          );
                                        },
                                      ),
                                  ],
                                ),
                                Gap(8.px),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
        );
      },
      context: context,
    );
  }
}
