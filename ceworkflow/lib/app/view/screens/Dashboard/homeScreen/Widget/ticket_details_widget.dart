import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/update_ticket_review_history.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TicketDetailsWidgetScreen extends ConsumerStatefulWidget {
  String? atmId;
  String? ticketNumber;
  TicketDetailsWidgetScreen(this.atmId, this.ticketNumber, {super.key});

  @override
  _TicketDetailsWidgetScreenState createState() =>
      _TicketDetailsWidgetScreenState();
}

class _TicketDetailsWidgetScreenState
    extends ConsumerState<TicketDetailsWidgetScreen> {
  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref
          .watch(updateTicketDownTimeController)
          .getRemarkHistory(widget.atmId!, widget.ticketNumber!);
    });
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
              backgroundColor: CeColors.backgroundColor,
              appBar: AppBar(
                centerTitle: true,
                leading: GestureDetector(
                  onTap: () {
                    ref.read(telemetryServiceController).collectEvent(
                        CollectEvents(
                            screen: "Ticket Details Screen",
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
                      )),
                ),
                title: Column(
                  children: [
                    Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket Number')}',
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 15.sp, color: CeColors.titleColor)),
                    GestureDetector(
                      onLongPress: () async {
                        await Clipboard.setData(ClipboardData(
                            text:
                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.ticketNumber : " "}'));
                      },
                      child: Text(
                          '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.ticketNumber : " "}',
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 16.sp, color: CeColors.valueColor)),
                    ),
                  ],
                ),
              ),
              body: ref
                          .watch(updateTicketDownTimeController)
                          .updateTicketDownCallResponse !=
                      null
                  ? SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CardWidget(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(15),
                                    ),
                                    color: Colors.white),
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

                                      ref
                                              .watch(
                                                  updateTicketDownTimeController)
                                              .showDetails
                                          ? Column(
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
                                            )
                                          : Container(),

                                      ref
                                              .watch(
                                                  updateTicketDownTimeController)
                                              .showDetails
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
                                                        "Ticket Details Screen",
                                                    action:
                                                        "Tapped on Expand and shrink up and down arrow of ticket details card."));
                                            ref
                                                    .watch(
                                                        updateTicketDownTimeController)
                                                    .showDetails =
                                                !ref
                                                    .watch(
                                                        updateTicketDownTimeController)
                                                    .showDetails;
                                            ref
                                                .watch(
                                                    updateTicketDownTimeController)
                                                .notifyListeners();
                                          },
                                          icon: Icon(
                                            ref
                                                    .watch(
                                                        updateTicketDownTimeController)
                                                    .showDetails
                                                ? Icons.keyboard_arrow_up
                                                : Icons.keyboard_arrow_down,
                                            size: 22.sp,
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),

                            UpdateTicketReviewHistory(),

                            SizedBox(
                              height: 10,
                            )

                            //bottom padding
                          ],
                        ),
                      ),
                    )
                  : Center(child: SmallCircularLoader()));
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
}
