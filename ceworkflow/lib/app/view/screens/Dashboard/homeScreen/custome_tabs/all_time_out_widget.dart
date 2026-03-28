import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_down_call.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_time_out.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/task_summary_filter_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

class AllTimeOutWidget extends ConsumerStatefulWidget {
  const AllTimeOutWidget({super.key});

  @override
  _AllTimeOutWidgetState createState() => _AllTimeOutWidgetState();
}

class _AllTimeOutWidgetState extends ConsumerState<AllTimeOutWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      ref.watch(homeScreenController).textEditingController.text = "";
      ref.watch(homeScreenController).searchBytimeoutTicket("");
      ref.watch(homeScreenController).notifyListeners();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTotal, 'Total')}: ${ref.watch(homeScreenController).timeoutTicket?.length ?? 0}',
                  style: TextStyleWrapper.textStyle600(
                      fontSize: 17.sp,
                      color: ColorWrapper.blackColor
                  ),
                ),
              ),
              InkWell(
                onTap: () {

                  // ref.read(homeScreenController).clearFilter(filterTypeEnum: FilterTypeEnum.downCall);
                  // ref.read(homeScreenController).notifyListeners();
                  Navigator.push(
                    NavigationService.navigatorKey.currentState!.context,
                    MaterialPageRoute(
                        builder: (context) => TaskSummaryFilterScreen(filterTypeEnum: FilterTypeEnum.TimeOut)),
                  );
                },
                child: Container(
                  // color: Colors.blue,
                  child: Text(
                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter')}',
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 17.sp,
                        color: ColorWrapper.hitachiRed
                    ),
                  ),
                ),
              ),
            ],
          ),

          ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount:
                  ref.watch(homeScreenController).timeoutTicket?.length ?? 0,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: ()
                  {
                    DialogUtils.showCustomDialogTimeOutError(context, ref, ref.watch(homeScreenController).timeoutTicket![index]);
                  },
                  child: Container(
                    margin: EdgeInsets.only(top:8.px,right: 8.px,left: 8.px),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomSliderWidget(
                            downCallListElement: ref.watch(homeScreenController).timeoutTicket![index],
                          ref: ref,
                        ),
                        SizedBox(
                          height: 4,
                        )
                      ],
                    ),
                  ),
                );
              }),
          SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }

  Widget slideRightBackground() {
    return Container(
      color: Colors.green,
      child: Align(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              width: 20,
            ),
            Icon(
              Icons.edit,
              color: Colors.white,
            ),
            Text(
              " Edit",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.left,
            ),
          ],
        ),
        alignment: Alignment.centerLeft,
      ),
    );
  }

  Widget slideLeftBackground() {
    return Container(
      color: Colors.red,
      child: Align(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Icon(
              Icons.delete,
              color: Colors.white,
            ),
            Text(
              " Delete",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.right,
            ),
            SizedBox(
              width: 20,
            ),
          ],
        ),
        alignment: Alignment.centerRight,
      ),
    );
  }
}
