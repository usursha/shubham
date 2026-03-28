import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../models/telemetry/telemetry_model.dart';

class AssignedAtmFilterLocationList extends ConsumerWidget {
  const AssignedAtmFilterLocationList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 70.w,
      height: 100.h,
      color: CeColors.whiteColor,
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: ref.read(assignedAtmController).locationFilterList.isEmpty ?
      Center(child: NoDataFoundWidget()) :
      SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 12,),

            Text(
                "Location",
              style: TextStyleWrapper.textStyle600(fontSize: 16.sp),
            ),

            SizedBox(height: 12,),

            Wrap(
              children: ref.read(assignedAtmController).locationFilterList.map((item){

                bool isSelected = ref.read(assignedAtmController).selectedFilterLocation.where((element) => element == item.locationName).length == 1;

                return GestureDetector(
                  onTap: ()
                  {
                    if(isSelected)
                    {
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Assigned Atm's filter screen",
                          action: "Removed the particular location ${item.locationName}"
                      ));
                      ref.watch(assignedAtmController).selectedFilterLocation.remove(item.locationName);
                      ref.watch(assignedAtmController).notifyListeners();
                    }else{
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Assigned Atm's filter screen",
                          action: "Selected the particular location ${item.locationName}"
                      ));
                      ref.watch(assignedAtmController).selectedFilterLocation.add(item.locationName);
                      ref.watch(assignedAtmController).notifyListeners();
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: isSelected ? CeColors.redColor : CeColors.whiteColor,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      border: Border.all(color: isSelected ? CeColors.whiteColor : CeColors.filterBorderColor)
                    ),
                    child: Text(
                      item.locationName,
                      maxLines: 2,
                      style: TextStyleWrapper.textStyle400(color: isSelected ? CeColors.whiteColor : CeColors.filterSelectedTabTextColor,fontSize: 16.sp),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
