import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/assigned_atm_filter_atm_list.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/assigned_atm_filter_bank_list.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/assigned_atm_filter_location_list.dart';
import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_outline_button_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../models/telemetry/telemetry_model.dart';

class AssignedAtmFilter extends ConsumerStatefulWidget {
  AssignedAtmFilter({super.key});

  @override
  ConsumerState<AssignedAtmFilter> createState() => _AssignedAtmFilterState();
}

class _AssignedAtmFilterState extends ConsumerState<AssignedAtmFilter> {

  List<Widget> filterTabList = [
    AssignedAtmFilterLocationList(),
    AssignedAtmFilterBankList(),
    AssignedAtmFilterAtmList()
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await ref.watch(assignedAtmController).getAssignedAtmFilter();
    });
  }

  @override
  Widget build(BuildContext context) {

    return ResponsiveSizer(
        builder: (context, orientation, screenType)
        {
          return Scaffold(
            backgroundColor: Color(0XFFF2F2F2),
            appBar: AppBar(
              centerTitle: true,
              leading: GestureDetector(
                  onTap: ()=> Navigator.pop(context),
                  child: SizedBox(
                      height: 24,
                      width: 24,
                      child: Center(
                        child: SvgPicture.asset("assets/images/back_icon.svg",
                          height: 24,
                          width: 24,),
                      ))),
              title: Text(
                  'Filter List',
                  style: TextStyleWrapper.textStyle500(color: CeColors.valueColor,fontSize: 17.sp)
              ),
            ),
            bottomNavigationBar: ref.watch(assignedAtmController).isFilterLoaded ? SizedBox(height: 0,) : Container(
              height: 10.h,
              width: 100.w,
              color: CeColors.whiteColor,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Expanded(
                    child: CustomOutlineButtonWidget(
                        text: "Cancel",
                        onClick: ()
                        {
                          ref.read(assignedAtmController).clearFilter();
                          ref.read(assignedAtmController).notifyListeners();
                            Navigator.pop(context);
                        }),
                  ),

                  SizedBox(width: 10,),

                  Expanded(
                    child: CustomButtonWidget(
                        ref: ref,
                        screenName: "Assigned Atms Filter screen",
                        text: "Show Results",
                        onClick: ()
                        {
                          ref.read(assignedAtmController).applyFilter();
                          Navigator.pop(NavigationService.navigatorKey.currentState!.context);
                        }),
                  )
                ],
              ),
            ),
            body: ref.watch(assignedAtmController).isFilterLoaded ?
               Center(
                 child: SmallCircularLoader(),
               ) :
            Row(
              children: [
                Container(
                  width: 30.w,
                  height: 100.h,
                  color: CeColors.filterHeadingBgColor,
                  child: SingleChildScrollView(
                    child: Column(
                      children: ref.read(assignedAtmController).filterHeadingList.map((item){
                        return GestureDetector(
                          onTap: ()
                          {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Assigned Atm's filter list screen",
                                action: "On Tap filter ${item.value}"
                            ));
                            ref.watch(assignedAtmController).selectedFilterTab = item.index;
                            ref.watch(assignedAtmController).notifyListeners();
                          },
                          child: Container(
                            width: 30.w,
                            height: 7.h,
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              border: Border.all(color: ref.read(assignedAtmController).selectedFilterTab == item.index ? CeColors.filterSelectedTabBgColor : CeColors.filterBorderColor),
                              color: ref.read(assignedAtmController).selectedFilterTab == item.index ? CeColors.filterSelectedTabBgColor : CeColors.filterUnselectedTabBgColor
                            ),
                            padding: EdgeInsets.all(10),
                            child: Text(
                              item.value,
                              maxLines: 5,
                              style: TextStyleWrapper.textStyle500(color: ref.read(assignedAtmController).selectedFilterTab == item.index ? CeColors.filterSelectedTabTextColor : CeColors.filterUnselectedTabTextColor,fontSize: 16.sp),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                SizedBox(
                  child: filterTabList[ref.read(assignedAtmController).selectedFilterTab],
                )
              ],
            ),
          );
        },
        context: context
    );
  }
}
