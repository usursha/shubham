import 'package:ceworkflow/app/models/dashboard_models/remark_history_model.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';

class UpdateTicketReviewHistory extends ConsumerStatefulWidget {
  const UpdateTicketReviewHistory({super.key});

  @override
  _UpdateTicketReviewHistoryState createState() =>
      _UpdateTicketReviewHistoryState();
}

class _UpdateTicketReviewHistoryState
    extends ConsumerState<UpdateTicketReviewHistory> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      // NavigationService.navigatorKey.currentState!
      //     .popUntil((route) => route.isFirst);
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    var remarkHistoryResponse =
        ref.read(updateTicketDownTimeController).remarkHistoryResponse;
    return CardWidget(
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(15),
              ),
              color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: ref.watch(updateTicketDownTimeController).remarkHistoryResponse == null ?
            SizedBox(
              height: 20.h,
                child: SmallCircularLoader()
            ) :
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAllRemarks, 'All Remarks')}',
                          style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: remarkHistoryResponse?.length ?? 0,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                      child: getCustomRemarkCard(remarkHistoryResponse![index], lpc,
                          dashboardScreenLtResponse),
                    );
                  },
                ),
              ],
            ),
          ),
        ));
  }

  Widget getCustomRemarkCard(RemarkHistoryResponse remarkHistoryResponse, lpc, DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return Container(
      child: Column(
        children: [
          SizedBox(
            height: 5,
          ),
          Row(
            children: [
              Text(
                remarkHistoryResponse.date ?? '',
                style: TextStyleWrapper.textStyle500(fontSize: 16.sp)
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Container(
              decoration: BoxDecoration(
                  border: Border.all(
                    color: CeColors.borderColor,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 6,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: getSubtitleRow(
                            "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUser, 'User')}",
                            remarkHistoryResponse.username ?? '',
                            context),
                      ),
                      Container(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: getSubtitleRow(
                            "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}",
                            remarkHistoryResponse.owner ?? '',
                            context),
                      ),

                      Container(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: getSubtitleRow(
                            "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSubCallType, 'Sub Call Type')}",
                            remarkHistoryResponse.subcallType ?? '',
                            context),
                      ),
                    ],
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: getSubtitleRow(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardRemarks, 'Remark')}',
                        remarkHistoryResponse.comment ?? '',
                        context),
                  ),
                  SizedBox(
                    height: 7,
                  ),
                ],
              ))
        ],
      ),
    );
  }

  Widget getSubtitleRow(String key, String value, con) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            key,
              style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 16.sp)
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          flex: 3,
          child: SelectableText.rich(
            onTap: (){
              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                  screen: "Ticket Details History Screen",
                  action: "Tapped on Remarks."
              ));
            },
            TextSpan(
            style: TextStyleWrapper.textStyle500(color: CeColors.valueColor,fontSize: 16.sp),
              children: buildTextSpans(value),
            ),
            toolbarOptions: ToolbarOptions(
              copy: true,
              selectAll: true,
            ),
          ),

          //  Text(
          //   value,
          //   style: GoogleFonts.lato(
          //     textStyle: const TextStyle(
          //       fontSize: 15,
          //       fontWeight: AppSize.fw600,
          //       color: Color(0XFF2D2D2D),
          //     ),
          //   ),
          // ),
        ),
      ],
    );
  }

  List<TextSpan> buildTextSpans(String text) {
    List<TextSpan> spans = [];
    RegExp phoneRegExp =
        RegExp(r'\b\d{10}\b'); // Matches a 10-digit phone number
    Iterable<RegExpMatch> matches = phoneRegExp.allMatches(text);
    int start = 0;

    for (RegExpMatch match in matches) {
      if (match.start > start) {
        spans.add(TextSpan(text: text.substring(start, match.start)));
      }

      final phoneNumber = match.group(0);
      spans.add(
        TextSpan(
          text: phoneNumber,
          style: TextStyle(
              color: Colors.blue, decoration: TextDecoration.underline),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                  screen: "Ticket Details Screen",
                  action: "Tapped on Mobile Number in ticket details with value $phoneNumber"
              ));
            _launchPhoneDialer(phoneNumber);} ,
        ),
      );

      start = match.end;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }

    return spans;
  }

  void _launchPhoneDialer(String? phoneNumber) async {
    if (phoneNumber != null) {
      final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
      if (await canLaunch(phoneUri.toString())) {
        await launch(phoneUri.toString());
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Could not launch $phoneUri'),
          ),
        );
        throw 'Could not launch $phoneUri';
      }
      // await ref.read(updateTicketDownTimeController).postCommonKnowlarityCall(agentContactNumber: phoneNumber);

    }
  }
}
