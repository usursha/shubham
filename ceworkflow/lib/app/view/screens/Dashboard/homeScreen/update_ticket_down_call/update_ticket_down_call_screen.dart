import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/promot_animated_bottom_modal.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_hpy_matrix_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_vendor_matrix_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/update_ticket_atm_history.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/update_ticket_remark_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_outline_button_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class UpdateTicketDownCallScreen extends ConsumerStatefulWidget {
  UpdateTicketDownCallScreen({super.key});

  @override
  _UpdateTicketDownCallScreenState createState() =>
      _UpdateTicketDownCallScreenState();
}

class _UpdateTicketDownCallScreenState
    extends ConsumerState<UpdateTicketDownCallScreen> {
  AnimationController? _controller;

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      // ref.watch(updateTicketDownTimeController).reset();

      if (!ref.watch(updateTicketDownTimeController).updateEnable) {
        DialogUtils.showDisableTicketMsg(
            NavigationService.navigatorKey.currentContext!, ref);
      }
    });
    // _controller = AnimationController(
    //   vsync: Scaffold.of(context),
    //   duration: Duration(milliseconds: 300),
    // );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    var updateTicketDownCallResponse =
        ref.read(updateTicketDownTimeController).updateTicketDownCallResponse;
    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
          return Scaffold(
              appBar: AppBar(
                centerTitle: true,
                leading: GestureDetector(
                    onTap: () {
                      ref.read(telemetryServiceController).collectEvent(
                          CollectEvents(
                              screen: "Update Ticket Down call Screen",
                              action: "Tapped on Screen back button"));
                      Navigator.pop(context);
                    },
                    child: SizedBox(
                        height: 24,
                        width: 24,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/images/back_icon.svg",
                            height: 24,
                            width: 24,
                          ),
                        ))),
                title: Column(
                  children: [
                    Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket Number')}',
                        style: TextStyleWrapper.textStyle500(
                            color: CeColors.titleColor)),
                    GestureDetector(
                      onLongPress: () async {
                        await Clipboard.setData(ClipboardData(
                            text:
                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.ticketNumber : " "}'));
                      },
                      child: Text(
                          '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.ticketNumber : " "}',
                          style: TextStyleWrapper.textStyle500(
                              color: CeColors.valueColor, fontSize: 17.sp)),
                    ),
                  ],
                ),
                actions: [
                  Builder(builder: (context) {
                    return IconButton(
                        onPressed: () async {
                          int? temp = await ref
                              .read(updateTicketDownTimeController)
                              .getPrompte(ref
                                      .watch(updateTicketDownTimeController)
                                      .selectedSubCallType ??
                                  '');

                          if (temp == 1) {
                            _controller = await AnimationController(
                              vsync: Scaffold.of(context),
                              duration: Duration(milliseconds: 300),
                            );
                            _showBottomSheet();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(
                                    'Something went wrong ,Try again !!!!'),
                              ),
                            );
                          }
                        },
                        icon: SvgPicture.asset("assets/images/question.svg"));
                  })
                ],
              ),
              backgroundColor: CeColors.backgroundColor,
              body: ref
                          .watch(updateTicketDownTimeController)
                          .updateTicketDownCallResponse !=
                      null
                  ? SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: AbsorbPointer(
                          absorbing: !ref
                              .watch(updateTicketDownTimeController)
                              .updateEnable,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(height: 15),

                              CardWidget(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 20, right: 20, top: 20),
                                  child: Column(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          getTitle(
                                              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketDetails, 'Ticket Details')}'),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardProblem, 'Problem')}:',
                                              value:
                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.problem : " "}'),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartTime, 'Start Time')}:',
                                              value:
                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.createdDateTime : " "}'),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardExpectedTat, 'Expected TAT')}:',
                                              value:
                                                  '${updateTicketDownCallResponse?.expectedTat != null ? "${updateTicketDownCallResponse!.expectedTat} hours" : ""}'),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          Divider()
                                        ],
                                      ),

                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          getTitle(
                                              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmDetails, 'ATM Details')}'),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmId, 'ATM ID')}:',
                                              value:
                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.atmNo : " "}',
                                              copy: true),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAddress, 'Address')}:',
                                              value:
                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.address : " "}'),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardMtdUptime, 'MTD Uptime')}:',
                                              value:
                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.mtdUptime : " "}%'),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          getSubtitleRow(
                                              key:
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCra, 'CRA')}:',
                                              value:
                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.cra : " "}'),
                                          SizedBox(
                                            height: 4,
                                          ),
                                          Divider()
                                        ],
                                      ),

                                      ref
                                              .read(
                                                  updateTicketDownTimeController)
                                              .expandDetails
                                          ? Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                getTitle(
                                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendorDetails, 'Vendor Details')}'),
                                                SizedBox(
                                                  height: 8,
                                                ),
                                                ListView.builder(
                                                    shrinkWrap: true,
                                                    itemCount:
                                                        updateTicketDownCallResponse!
                                                                .vendorDetails!
                                                                .length ??
                                                            0,
                                                    itemBuilder:
                                                        (BuildContext context,
                                                            int index) {
                                                      return Column(
                                                        children: [
                                                          getSubtitleRow(
                                                              key:
                                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.vendorDetails![index].type : " "}:',
                                                              value:
                                                                  '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.vendorDetails![index].name : " "}'),
                                                          SizedBox(
                                                            height: 4,
                                                          ),
                                                        ],
                                                      );
                                                    }),
                                                Divider()
                                              ],
                                            )
                                          : Container(),

                                      //second col

                                      IconButton(
                                          onPressed: () {
                                            ref
                                                .read(
                                                    telemetryServiceController)
                                                .collectEvent(CollectEvents(
                                                    screen:
                                                        "Update Ticket Down call Screen",
                                                    action:
                                                        "Tapped on Expand or close button"));
                                            ref
                                                    .read(
                                                        updateTicketDownTimeController)
                                                    .expandDetails =
                                                !ref
                                                    .read(
                                                        updateTicketDownTimeController)
                                                    .expandDetails;
                                            ref
                                                .read(
                                                    updateTicketDownTimeController)
                                                .notifyListeners();
                                          },
                                          icon: Icon(
                                            ref
                                                    .read(
                                                        updateTicketDownTimeController)
                                                    .expandDetails
                                                ? Icons.keyboard_arrow_up
                                                : Icons.keyboard_arrow_down,
                                            color: CeColors.redColor,
                                            size: 22.sp,
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              CardWidget(
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/login/support_user.svg',
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNeedHelp, 'Need help?')}',
                                                style: TextStyleWrapper
                                                    .textStyle600(
                                                        fontSize: 17.sp)),
                                            Text(
                                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartConversationWithOutAgent, 'Start conversation with our agent')}.',
                                                style: TextStyleWrapper
                                                    .textStyle400(
                                                        fontSize: 17.sp,
                                                        color: CeColors
                                                            .titleColor)),
                                            SizedBox(
                                              height: 7,
                                            ),
                                            Row(
                                              children: [
                                                Flexible(
                                                  child:
                                                      CustomOutlineButtonWidget(
                                                    text:
                                                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardHpyMatrix, 'HPY Matrix')}',
                                                    onClick: () async {
                                                      ref
                                                          .read(
                                                              telemetryServiceController)
                                                          .collectEvent(CollectEvents(
                                                              screen:
                                                                  "Update Ticket Down call Screen",
                                                              action:
                                                                  "Tapped on Hpy Matrix Button."));
                                                      DialogUtils.showLoader(
                                                          NavigationService
                                                              .navigatorKey
                                                              .currentState!
                                                              .context);
                                                      int? temp = await ref
                                                          .read(
                                                              updateTicketDownTimeController)
                                                          .getUTHpyMatrix(
                                                              updateTicketDownCallResponse!
                                                                  .atmNo!);
                                                      Navigator.of(
                                                              NavigationService
                                                                  .navigatorKey
                                                                  .currentState!
                                                                  .context)
                                                          .pop();
                                                      if (temp == 1) {
                                                        Navigator.of(context).push(
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        const UpdateTicketHypMatrixScreen()));
                                                      } else {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            backgroundColor:
                                                                Colors.red,
                                                            content: Text(
                                                                'Something went wrong ,Try again !!!!'),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                    height: 32,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 7,
                                                ),
                                                Flexible(
                                                  child:
                                                      CustomOutlineButtonWidget(
                                                    text:
                                                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendorMatrix, 'Vendor Matrix')}',
                                                    onClick: () async {
                                                      ref
                                                          .read(
                                                              telemetryServiceController)
                                                          .collectEvent(CollectEvents(
                                                              screen:
                                                                  "Update Ticket Down call Screen",
                                                              action:
                                                                  "Tapped on Hpy Vendor Matrix."));
                                                      DialogUtils.showLoader(
                                                          NavigationService
                                                              .navigatorKey
                                                              .currentState!
                                                              .context);
                                                      int? temp = await ref
                                                          .read(
                                                              updateTicketDownTimeController)
                                                          .getUTVendorMatrix(
                                                              updateTicketDownCallResponse
                                                                      ?.vendorDetails
                                                                      ?.first
                                                                      .name ??
                                                                  '',
                                                              updateTicketDownCallResponse
                                                                      ?.atmNo ??
                                                                  '');
                                                      Navigator.of(
                                                              NavigationService
                                                                  .navigatorKey
                                                                  .currentState!
                                                                  .context)
                                                          .pop();
                                                      if (temp == 1) {
                                                        Navigator.of(context).push(
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        const UpdateTicketVendorMatrixScreen()));
                                                      } else {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            backgroundColor:
                                                                Colors.red,
                                                            content: Text(
                                                                'Something went wrong ,Try again !!!!'),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                    height: 32,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(
                                height: 10,
                              ),

                              !ref
                                      .watch(updateTicketDownTimeController)
                                      .updateEnable
                                  ? Text(
                                      "Ticket pending to dispatch from Helpdesk team.",
                                      //"Ticket is pending from HD(Help Desk) team",
                                      style: TextStyleWrapper.textStyle600(
                                          fontSize: 16.sp,
                                          color: CeColors.redColor),
                                    )
                                  : SizedBox(),

                              SizedBox(
                                height: 10,
                              ),

                              UpdateTicketRemarkWidget(
                                  atmId: updateTicketDownCallResponse!.atmNo,
                                  ticketNumber: updateTicketDownCallResponse!
                                      .ticketNumber),

                              SizedBox(
                                height: 15,
                              ),

                              UpdateTicketAtmHistory(
                                atmId: updateTicketDownCallResponse!.atmNo,
                              ),

                              SizedBox(
                                height: 30,
                              )

                              //bottom padding
                            ],
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: SizedBox(
                      width: 50,
                      height: 50,
                      child: LoadingIndicator(
                        indicatorType: Indicator.ballGridPulse,
                        colors: const [Colors.red],
                        strokeWidth: 2,
                        backgroundColor: Colors.transparent,
                      ),
                    )));
        });
  }

  Widget getTitle(String title) {
    return Text(title,
        style: TextStyleWrapper.textStyle600(
            color: CeColors.blackColor, fontSize: 17.sp));
  }

  Widget getSubtitleRow(
      {required String key, required String value, bool copy = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Text(key,
              style: TextStyleWrapper.textStyle400(
                  color: CeColors.titleColor, fontSize: 16.sp)),
        ),
        Expanded(
          flex: 2,
          child: GestureDetector(
            onLongPress: () async {
              if (copy) {
                await Clipboard.setData(ClipboardData(text: value));
              }
            },
            child: Text(value,
                maxLines: 10,
                style: TextStyleWrapper.textStyle500(
                    color: CeColors.valueColor, fontSize: 16.sp)),
          ),
        ),
      ],
    );
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      transitionAnimationController: _controller,
      builder: (context) {
        return AnimatedBottomModal();
      },
    );
  }
}
