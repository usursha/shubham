import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_down_call.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/task_summary_filter_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

class AllDownCallWidget extends ConsumerStatefulWidget {
  const AllDownCallWidget({super.key});

  @override
  _AllDownCallWidgetState createState() => _AllDownCallWidgetState();
}

class _AllDownCallWidgetState extends ConsumerState<AllDownCallWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      ref.watch(homeScreenController).textEditingController.text = "";
      ref.watch(homeScreenController).searchByDowncall("");
      ref.watch(homeScreenController).notifyListeners();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return SingleChildScrollView(
        child: Column(
          children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTotal, 'Total')}: ${ref.watch(homeScreenController).downTicket?.length ?? 0}',
                style: TextStyleWrapper.textStyle600(
                  fontSize: 17.sp,
                  color: ColorWrapper.blackColor1
                ),
              ),
              InkWell(
                onTap: (){
                  // ref.read(homeScreenController).clearFilter(filterTypeEnum: FilterTypeEnum.downCall);
                  // ref.read(homeScreenController).notifyListeners();
                  Navigator.push(
                    NavigationService.navigatorKey.currentState!.context,
                    MaterialPageRoute(
                        builder: (context) => TaskSummaryFilterScreen(filterTypeEnum: FilterTypeEnum.downCall)),
                  );
                },
                child: Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter')}',
                  style: TextStyleWrapper.textStyle400(
                    fontSize: 17.sp,
                    color: ColorWrapper.hitachiRed
                  ),
                ),
              )
            ],
          ),
          ListView.builder(
           shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: ref.watch(homeScreenController).downTicket?.length ?? 0,
            itemBuilder: (context,index){
             return Container(
               margin: EdgeInsets.only(top:8.px,right: 8.px,left: 8.px),
               child:Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 mainAxisSize: MainAxisSize.min,
                 mainAxisAlignment: MainAxisAlignment.start,
                 children: [
                   GestureDetector(
                     onTap: () async {
                       // final isClosed = controller.actionPaneType.value ==
                       //     ActionPaneType.none; // you can use this to check if its closed
                       // if (isClosed) {
                       //   // use this to open it
                       //   controller.openEndActionPane(
                       //     curve: Curves.decelerate,
                       //   );
                       // } else {
                       //   // if you want to close the ActionPane
                       //   controller.close();
                       // }

                       DialogUtils.showLoader(NavigationService
                           .navigatorKey.currentState!.context);
                       int? tempDT = await ref!
                           .read(updateTicketDownTimeController)
                           .getUpdateTicketDownTime(
                           ref
                               .watch(homeScreenController)
                               .downTicket![index]!
                               .atmId!,
                           ref
                               .watch(homeScreenController)
                               .downTicket![index]!
                               .ticketNumber!);

                       if (tempDT == 1) {
                         Navigator.of(NavigationService
                             .navigatorKey.currentState!.context)
                             .pop();
                         Navigator.push(
                           NavigationService
                               .navigatorKey.currentState!.context,
                           MaterialPageRoute(
                               builder: (context) =>
                                   TicketDetailsWidgetScreen(
                                       ref
                                           .watch(homeScreenController)
                                           .downTicket![index]!
                                           .atmId!,
                                       ref
                                           .watch(homeScreenController)
                                           .downTicket![index]!
                                           .ticketNumber!)),
                         );
                       } else {
                         Navigator.of(NavigationService
                             .navigatorKey.currentState!.context)
                             .pop();
                         ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                             backgroundColor: Colors.red,
                             content:
                             Text('Something went wrong ,Try again !!!!'),
                           ),
                         );
                       }
                     },
                     child: AbsorbPointer(
                       absorbing: false,
                       child: CustomSliderWidget(
                         downCallListElement: ref.watch(homeScreenController).downTicket[index],
                         isEnableSlide: index == 0,
                         ref: ref,
                       ),
                     ),
                   ),
                   //Divider()

                 ],
               )
             );
            },

        )
      ],
    ));
  }
}
