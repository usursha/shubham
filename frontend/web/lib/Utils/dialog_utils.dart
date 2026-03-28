import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/dual_buttons.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/Auth/onboarding/models/args/user_verification_args.dart';
import 'package:ops360/View/Auth/onboarding/ui/comps/user_verification_content.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/numbers_ce_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';
import 'package:ops360/View/CM/riverpod_controllers.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

import '../Common_Widgets/outlined_dropdown.dart';
import '../Common_Widgets/outlined_text_field.dart';
import '../Data/Remote/Network/retrofit/api_calls.dart';

class DialogUtils {
  DialogUtils._internal();

  static void showCurrentUptimeDialouge(BuildContext context, String upTime, double percentage, int atmCount) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              // height: MediaQuery.of(context).size.height - 430,
              // width: 500,
              width: MediaQuery.of(context).size.width * 0.3,
              child: Row(
                children: [
                  CurrentUpTimeWidget(percentage: percentage, upTime: upTime, atmCount: atmCount, route: 'popup')
                ],
              ),
            ),
          );
        });
  }

  static void showMachinesDialouge(
    BuildContext context,
    int upMachines,
    int downMachines,
  ) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              // height: MediaQuery.of(context).size.height - 430,
              width: MediaQuery.of(context).size.width * 0.3,
              child: Row(
                children: [
                  MachinesWidget(
                    upMachines: upMachines,
                    downMachines: downMachines,
                    route: 'popup',
                  )
                ],
              ),
            ),
          );
        });
  }

  static void showTicketRaisedsDialouge(
    BuildContext context,
    int breakDown,
    int service,
    int updated,
  ) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              // height: MediaQuery.of(context).size.height - 430,
              //width: 500,
              width: MediaQuery.of(context).size.width * 0.3,

              child: Row(
                children: [
                  TicketRaisedsWidget(
                    breakDown: breakDown,
                    service: service,
                    updated: updated,
                    route: 'popup',
                  )
                ],
              ),
            ),
          );
        });
  }

  static void showNumberOfCeWidgetDialouge(
    BuildContext context,
    int active,
    int inactive,
  ) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              width: 500,
              child: Row(
                children: [NumberOfCeWidget(route: 'popup', active: active, inactive: inactive)],
              ),
            ),
          );
        });
  }

  static void showCustomDialog(
    BuildContext context, {
    required String iconName,
    String? title,
    String? subtitle,
    required String buttonName,
    required bool showHome,
    required Function()? onPressedHome,
    required Function()? onPressed,
  }) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            shadowColor: Colors.black,
            title: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [SvgPicture.asset('assets/images/$iconName.svg')],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 600,
              width: 500,
              color: Colors.white,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          '$title',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          '$subtitle',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: onPressed,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: Text(
                        '$buttonName',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  if (showHome)
                    TextButton(
                        child: Text(
                          'Back to Home ',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: AppSize.fw600,
                            color: AppColor.greyLightColor,
                          ),
                        ),
                        onPressed: onPressedHome)
                ],
              ),
            ),
          );
        });
  }

  static Future<T?> showSuccessAlert<T>(BuildContext context,
      {String? title, String? subtitle, Function(BuildContext context)? onPressedPositiveButton}) async {
    return await showAlert<T>(
      context,
      icon: 'assets/images/green_tick.svg',
      title: title,
      subtitle: subtitle,
      positiveButtonText: 'Okay',
      barrierDismissible: false,
      onPressedPositiveButton: onPressedPositiveButton ??
          (ctx) {
            // pop the dialog
            Navigator.of(ctx).pop();

            // navigate to the back of the current screen
            context.router.pop();

            //       // if (subtitle!.contains('You have successfully approved the ticket number')) {
            //       //   Navigator.of(context).maybePop();
            //       //
            //       //   // navState!.pop();
            //       //   // navState!.pop();
            //       // }
            //       //
            //       // if (subtitle.contains('You have successfully rejected the ticket number')) {
            //       //   navState!.pop();
            //       //   navState!.pop();
            //       //   // navState!.pop();
            //       // }
          },
    );
  }

  static Future<T?> showFailureAlert<T>(BuildContext context, {String? title, String? subtitle}) async {
    return await showAlert<T>(context,
        icon: 'assets/images/red_tick.svg',
        title: title,
        subtitle: subtitle,
        positiveButtonText: 'Okay', onPressedPositiveButton: (dialogCtx) {
      Navigator.of(dialogCtx).maybePop();
    });
  }

  static void showRejectAlert(
    BuildContext context, {
    required List<String> reason,
    // required Function()? onPressed,
  }) {
    showDialog(
        context: context,
        builder: (_) {
          String selectedReason = "Other";
          if (reason.isEmpty)
            reason = ["Other"];
          else
            selectedReason = reason.first;
          TextEditingController commentController = TextEditingController(text: '');
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            shadowColor: Colors.black,
            title: Padding(
              padding: EdgeInsets.only(top: 40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [SvgPicture.asset('assets/images/red_tick.svg')],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 600,
              width: 500,
              color: Colors.white,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          'Share reason for user rejection',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // const Text(""),
                        OutlinedDropdown(
                            items: reason,
                            onChanged: (val) {
                              debugPrint('val = $val');
                              selectedReason = '$val';
                            },
                            selectedValue: selectedReason,
                            enabled: selectedReason == 'Other',
                            label: "Select reason for rejection"),
                        SizedBox(
                          height: 15,
                        ),
                        Visibility(
                          visible: selectedReason != 'Other',
                          child: OutlinedTextField(
                            controller: commentController,
                            label: 'Other Reason:',
                            maxlines: 3,
                            enabled: true,
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: DualButtons(
                          positiveButtonText: "Okay",
                          negativeButtonText: "Submit",
                          onPressedPositiveButton: () {},
                          onPressedNegativeButton: () {},
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  // ElevatedButton(
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: AppColor.redColor, // Background color
                  //   ),
                  //   onPressed: onPressed,
                  //   child: Padding(
                  //     padding: const EdgeInsets.only(left: 18.0, right: 18),
                  //     child: Text(
                  //       '$buttonName',
                  //       style: TextStyle(
                  //         fontSize: 17,
                  //         fontWeight: AppSize.fw600,
                  //         color: AppColor.whiteColor,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // if (showHome)
                  //   TextButton(
                  //       child: Text(
                  //         'Back to Home ',
                  //         style: TextStyle(
                  //           fontSize: 15,
                  //           fontWeight: AppSize.fw600,
                  //           color: AppColor.greyLightColor,
                  //         ),
                  //       ),
                  //       onPressed: onPressedHome)
                ],
              ),
            ),
          );
        });
  }

  // 1 -> Verification Successful
  // 0 -> Verification Failure
  // null -> Sheet Dismissed (Not Applicable at the moment as sheet is not dismissible)
  static Future<int?> showUserVerificationSheet(BuildContext context, UserVerificationArgs args) async {
    return await showBottomSheet<int?>(
      context,
      child: UserVerificationContent(
        args: args,
      ),
      constraints: const BoxConstraints(maxWidth: 480),
      dismissible: false,
      draggable: false,
    );
  }

  static Future<T?> showAlert<T>(
    BuildContext context, {
    String? icon,
    String? title,
    String? subtitle,
    String? positiveButtonText,
    String? negativeButtonText,
    bool barrierDismissible = true,
    required Function(BuildContext context) onPressedPositiveButton,
    VoidCallback? onPressedNegativeButton,
  }) async {
    return await showDialog<T>(
        context: context,
        barrierDismissible: barrierDismissible,
        builder: (ctx) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            shadowColor: Colors.black,
            title: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon case var icn? when icn.isNotNullAndWithChars)
                    // Image(
                    //   image: Svg(icn),
                    // ),
                    SvgPicture.asset(icn)
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 600,
              width: 500,
              color: Colors.white,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title case var t? when t.isNotNullAndWithChars)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              t,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw400,
                                  color: AppColor.blackColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (subtitle case var st? when st.isNotNullAndWithChars)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                st,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: AppSize.fw400,
                                    color: AppColor.greyLightColor,
                                  ),
                                ),
                              ),
                            ),
                          ]),
                    ),
                  DualButtons(
                    positiveButtonText: positiveButtonText,
                    negativeButtonText: negativeButtonText,
                    onPressedPositiveButton: () => onPressedPositiveButton.call(ctx),
                    onPressedNegativeButton: onPressedNegativeButton,
                  )
                ],
              ),
            ),
          );
        });
  }

  static Future<T?> showAlert2<T>(BuildContext context, {Widget? child, bool dismissable = true}) async {
    return await showDialog<T>(
        context: context,
        barrierDismissible: dismissable,
        builder: (BuildContext ctx) {
          return StatefulBuilder(builder: (context, setState) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: child ??
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 256.0,
                  ),
            );
          });
        });
  }

  static Future<T?> showBottomSheet<T>(BuildContext context,
      {Widget? child,
      bool dismissible = true,
      bool draggable = true,
      BoxConstraints? constraints,
      Offset? anchorPoint,
      ShapeBorder? shape}) async {
    return await showModalBottomSheet<T>(
        context: context,
        isDismissible: dismissible,
        isScrollControlled: draggable,
        constraints: constraints,
        anchorPoint: anchorPoint,
        shape: shape ??
            const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
                bottomLeft: Radius.zero,
                bottomRight: Radius.zero,
              ),
            ),
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: child ??
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 256.0,
                  ),
            );
          });
        });
  }
}

///////////////////////////////////////////////////
class RejectAlertDialog extends ConsumerStatefulWidget {
  final List<String> reasons;
  final ticketData;
  final Function(BuildContext context)? onPressedPositiveButton;

  const RejectAlertDialog({
    super.key,
    required this.ticketData,
    required this.reasons,
    this.onPressedPositiveButton,
  });

  @override
  _RejectAlertDialogState createState() => _RejectAlertDialogState();
}

class _RejectAlertDialogState extends ConsumerState<RejectAlertDialog> {
  late String selectedReason;
  late TextEditingController commentController;

  @override
  void initState() {
    super.initState();
    selectedReason = widget.reasons.isEmpty ? "Other" : widget.reasons.first;
    commentController = TextEditingController(text: '');
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (dialogCtx, setState) {
        bool isOtherSelected = selectedReason == 'Other';
        return AlertDialog(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shadowColor: Colors.black,
          content: Stack(children: [
            Container(
              width: 400.px,
              height: isOtherSelected ? 450.px : 350.px,
              color: AppColor.whiteColor,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 35.px, horizontal: 20.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Center(
                      child: SvgPicture.asset(
                        "assets/images/red_tick.svg",
                        height: 70.px,
                        width: 70.px,
                      ),
                    ),
                    SizedBox(
                      height: 20.px,
                    ),
                    Center(
                      child: Text(
                        "Share reason for user rejection",
                        style: GoogleFonts.lato(
                            fontSize: 17.px,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4.px,
                            color: AppColor.blackColor),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          OutlinedDropdown(
                            items: widget.reasons,
                            icon: Icons.arrow_drop_down,
                            onChanged: (val) {
                              setState(() {
                                selectedReason = val.toString();
                              });
                            },
                            selectedValue: selectedReason,
                            enabled: true,
                            label: "Select Reason For Rejection:",
                          ),
                          SizedBox(height: 15),
                          Visibility(
                              visible: selectedReason == 'Other',
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Other Reason:",
                                    style: GoogleFonts.lato(
                                        fontWeight: AppSize.fw600,
                                        fontSize: 15.px,
                                        letterSpacing: -0.4.px,
                                        color: AppColor.blackColor),
                                  ),
                                  SizedBox(
                                    height: 8.px,
                                  ),
                                  TextFormField(
                                    controller: commentController,
                                    maxLines: 3,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return "This field cannot be empty.";
                                      }

                                      // Check if input contains at least one alphabet
                                      final containsAlphabet = RegExp(r'[a-zA-Z]').hasMatch(value);
                                      if (!containsAlphabet) {
                                        return "Input must contain at least one alphabet.";
                                      }

                                      return null; // Valid input
                                    },
                                    decoration: InputDecoration(
                                        contentPadding:
                                            EdgeInsets.only(top: 12.px, bottom: 12.px, right: 16.px, left: 16.px),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.px),
                                          borderSide: BorderSide(color: Color(0XFFD9D9D9), width: 1.0),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8.px),
                                          borderSide: BorderSide(color: Color(0XFFD9D9D9), width: 1.0),
                                        ),
                                        hintText: "Comments",
                                        hintStyle: GoogleFonts.lato(
                                            letterSpacing: -0.4.px,
                                            color: Color(0XFF737373),
                                            fontSize: 16.px,
                                            fontWeight: AppSize.fw400)),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.px),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: DualButtons(
                            positiveButtonText: "Reset",
                            negativeButtonText: "Submit",
                            onPressedPositiveButton: () {
                              reset();
                            },
                            onPressedNegativeButton: () {
                              if (validate()) {
                                submit(dialogCtx);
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
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                icon: Icon(Icons.close, color: AppColor.redColor),
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
              ),
            ),
          ]),
        );
      },
    );
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  void reset() {
    commentController.text = "";
  }

  Future<void> submit(BuildContext dialogCtx) async {
    if (!mounted) return;
    final comment = commentController.text.trim();
    final containsAlphabet = RegExp(r'[a-zA-Z]').hasMatch(comment);
    if (selectedReason.contains("Other") && (comment.isEmpty || !containsAlphabet)) {
      // DialogUtils.showFailureAlert(
      //   context,
      //   title: "Validation Error",
      //   subtitle: "Please provide a valid comment containing at least one alphabet.",
      // );
      Fluttertoast.showToast(msg: "Please provide alpha numeric comment");
      return; // Stop further execution if validation fails
    }
    final requestBody = {
      "atmId": "${widget.ticketData['atmId']}",
      "status": "rejected",
      "ticketNumber": "${widget.ticketData['ticketNumber']}",
      // "refNo": "",//currently empty update once we got this value by API
      "userName": "${widget.ticketData['createdBy']}",
      // "checkerName": await SharedPrefUtils.getString(UserDetails.userFirstName)?? "",
      "checkerRejectReason": selectedReason.contains("Other") ? selectedReason : "",
      "checkerComment": selectedReason.contains("Other") ? commentController.text : selectedReason
    };

    print('rejected request ----> $requestBody');

    final rejectTicketResponseTemp = await RejectTicket.apiCall(requestBody: requestBody);
    if (!mounted) return;
    if (rejectTicketResponseTemp == null) {
      DialogUtils.showFailureAlert(context,
          title: "Failed!", subtitle: "Failed to approved the ticket number ${widget.ticketData['ticketNumber']}. ");
      return;
    } else if (rejectTicketResponseTemp.contains('rejected  Successfully')) {
      if (mounted) {
        // removing the reset dialog through default navigator
        Navigator.pop(dialogCtx, "sachin");
        DialogUtils.showSuccessAlert(
          context,
          title: "Success!",
          subtitle:
              "You have successfully rejected the ticket number ${widget.ticketData['ticketNumber']}.Rejection details are shared with respective creator.",
          onPressedPositiveButton: widget.onPressedPositiveButton,
        );
      }
    } else {
      DialogUtils.showFailureAlert(context,
          title: "Failed!", subtitle: "Failed to rejected the ticket number ${widget.ticketData['ticketNumber']}.");
    }
  }

  bool validate() {
    if (selectedReason == ("Other") && commentController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Comment can not be empty');
      return false;
    } else {
      return true;
    }
  }

  Future<void> updateRaisedTicketList() async {
    final raisedTicketsTemp = await RaisedTicket.apiCall();
    if (raisedTicketsTemp == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    List raisedTickets = [];

    if (raisedTicketsTemp.isNotEmpty) {
      raisedTickets = jsonDecode(raisedTicketsTemp);
      if (mounted) {
        setState(() {
          // this.raisedTickets = raisedTickets;
          ref.watch(raisedTicketsController).raisedTickets = raisedTickets;
          ref.watch(raisedTicketsController).notifyListeners();
        });
      }
    }
  }
}

// To show the dialog, you would call:
// showDialog(context: context, builder: (_) => RejectAlertDialog(reasons: ["Reason 1", "Reason 2"]));
