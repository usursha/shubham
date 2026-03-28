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

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';

class TicketDetailsHistoryScreen extends ConsumerStatefulWidget {
  String atmId;
  String ticketNumber;

  TicketDetailsHistoryScreen(this.atmId, this.ticketNumber, {super.key});

  @override
  _TicketDetailsHistoryScreenState createState() =>
      _TicketDetailsHistoryScreenState();
}

class _TicketDetailsHistoryScreenState
    extends ConsumerState<TicketDetailsHistoryScreen> {
  bool showDetails = false;

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref
          .watch(updateTicketDownTimeController)
          .getRemarkHistory(widget.atmId, widget.ticketNumber);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    var updateTicketDownCallResponse = ref
        .read(updateTicketDownTimeController)
        .updateTicketDownCallHistoryResponse;

    return Scaffold(
        backgroundColor: Color(0XFFF2F2F2),
        appBar: AppBar(
          centerTitle: true,
          leading: GestureDetector(
              onTap: () {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Ticket Details History Screen",
                    action: "Tapped on Screen back button."));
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
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Ticket Details History Screen",
                      action:
                          "OnLongPress Copied ticket number ${updateTicketDownCallResponse?.ticketNumber ?? ""}."));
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
        ),
        body: ref
                    .watch(updateTicketDownTimeController)
                    .updateTicketDownCallResponse !=
                null
            ? Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        color: CeColors.backgroundColor,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 15,
                              ),

                              CardWidget(
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                      color: Colors.white),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    child: Column(
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            getTitle('Ticket Details'),
                                            SizedBox(
                                              height: 8,
                                            ),
                                            getSubtitleRow('Problem:',
                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.problem : " "}'),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            getSubtitleRow('Start Time:',
                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.createdDateTime : " "}'),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            getSubtitleRow('Expected TAT:',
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
                                            getTitle('ATM Details'),
                                            SizedBox(
                                              height: 8,
                                            ),
                                            getSubtitleRow('ATM ID:',
                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.atmNo : ""}'),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            getSubtitleRow('Address:',
                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.address : ""}'),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            getSubtitleRow('MTD Uptime:',
                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.mtdUptime : " "}%'),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            getSubtitleRow('CRA:',
                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.cra : " "}'),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            Divider()
                                          ],
                                        ),

                                        showDetails
                                            ? Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  getTitle('Vendor Details'),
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
                                                                '${updateTicketDownCallResponse != null ? updateTicketDownCallResponse.vendorDetails![index].type : " "}:',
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
                                                          "Ticket Details History Screen",
                                                      action:
                                                          "Tapped on Expand or Close Arrow in ticket details card."));
                                              setState(() {});
                                              showDetails = !showDetails;
                                            },
                                            icon: Icon(
                                              showDetails
                                                  ? Icons.keyboard_arrow_up
                                                  : Icons.keyboard_arrow_down,
                                              size: 35,
                                            ))
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),

                              ref
                                          .watch(updateTicketDownTimeController)
                                          .remarkHistoryResponse !=
                                      null
                                  ? UpdateTicketReviewHistory()
                                  : Center(
                                      child: Container(
                                        child: CircularProgressIndicator(
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),

                              SizedBox(
                                height: 30,
                              )

                              //bottom padding
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Center(child: SmallCircularLoader()));
  }

  Widget getTitle(String title) {
    return Text(title,
        style: TextStyleWrapper.textStyle600(
            fontSize: 17.sp, color: CeColors.valueColor));
  }

  Widget getSubtitleRow(String key, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            key,
            maxLines: 5,
            style: TextStyleWrapper.textStyle400(
                fontSize: 16.sp, color: CeColors.titleColor),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            value,
            maxLines: 5,
            style: TextStyleWrapper.textStyle400(
                fontSize: 16.sp, color: CeColors.valueColor),
          ),
        ),
      ],
    );
  }
}
