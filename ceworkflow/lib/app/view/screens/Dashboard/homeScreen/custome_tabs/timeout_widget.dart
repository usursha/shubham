import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_down_call.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_time_out.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/view_more_task_summary.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../../../shared/loaders.dart';

class TimeoutWidget extends ConsumerStatefulWidget {
  const TimeoutWidget({super.key});

  @override
  _TimeoutWidgetState createState() => _TimeoutWidgetState();
}

class _TimeoutWidgetState extends ConsumerState<TimeoutWidget> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = ref.watch(languageProvider).dashboardScreenLtResponse;
    return ref.watch(homeScreenController).isHomeAPILoaded ? SizedBox(height: 20.h,child: Center(child: SmallCircularLoader(),)) : ref.watch(homeScreenController).timeoutTicket!.length == 0 ?
    SizedBox(
      height: 10.h,
      child: Center(
        child: Text(
          "No Data Found...",
          style: TextStyleWrapper.textStyle400(color: CeColors.grayColor),
        ),
      ),
    ) :
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [

        const SizedBox(height: 8,),

        ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: ref.watch(homeScreenController).timeoutTicket != null
                ? ref.watch(homeScreenController).timeoutTicket!.length > 5
                    ? 5
                    : ref.watch(homeScreenController).timeoutTicket!.length
                : 0,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: ()
                {
                  DialogUtils.showCustomDialogTimeOutError(context, ref, ref.watch(homeScreenController).timeoutTicket![index]);
                },
                child: CustomSliderWidget(
                    downCallListElement: ref.watch(homeScreenController).timeoutTicket![index],
                  isEnableSlide: false,
                  isTimeout: true,
                  ref: ref,
                ),
              );
            }),

        ref.watch(homeScreenController).siteVisit == null ? Center(child: const Text("No Data Found")) :
        ref.watch(homeScreenController).timeoutTicket!.length > 5 ?
          Center(
            child: TextButton(
              onPressed: () {
                ref.read(homeScreenController).controllerTabView = 2;
                ref.read(homeScreenController).notifyListeners();
                Navigator.push(
                  NavigationService.navigatorKey.currentState!.context,
                  MaterialPageRoute(
                      builder: (context) => ViewMoreTaskSummaryScreen()),
                );
              },
              child: Text(
                "${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardViewMore, 'View more')}",
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.red,
                    fontSize: 16,
                    fontWeight: AppSize.fw400,
                    color: Color(0XFFB1000E),
                  ),
                ),
              ),
            ),
          ) : const SizedBox(),


        SizedBox(height: 1.h,),
      ],
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}
