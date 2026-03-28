import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';
import '../../../../../../view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import '../../../../../../view_model/dashboard_controller/home_screen_controller.dart';
class AtmOwnerFilter extends ConsumerStatefulWidget {
 // final Function(int) valueChanged;

  const AtmOwnerFilter({super.key});

  @override
  ConsumerState<AtmOwnerFilter> createState() => _AtmOwnerFilterState();
}

class _AtmOwnerFilterState extends ConsumerState<AtmOwnerFilter> {
  @override
  void initState() {

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   ref.watch(assignedAtmController).getAtmOwner();
    //   if (ref.watch(homeScreenController).apiCallStart != false) {
    //     ref.watch(homeScreenController).stopTimer();
    //   }
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(assignedAtmController).getAtmOwner();
    });

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final assignedAtmResponse = ref.watch(assignedAtmController).atmOwnerFilter;
    if (assignedAtmResponse == null || assignedAtmResponse.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        Expanded(
          child:Container(
            padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Owner',
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16,
                    color: Color(0XFF2D2D2D),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Expanded(
                  child: Wrap(
                    children: List<Widget>.generate(
                        assignedAtmResponse.length,
                            (int index){
                          return Padding(
                            padding: const EdgeInsets.only(right: 10, bottom: 10),
                            child: ChoiceChip(
                              checkmarkColor: ref.read(assignedAtmController).selectedSortBy == index
                                  ? Colors.white
                                  : Color(0XFF737373),
                              showCheckmark: false,
                              selectedColor: Color(0XFFB1000E),
                              label: Text(
                                assignedAtmResponse[index].broadCategory ??'No Owner',

                                style: TextStyleWrapper.textStyle400(
                                  fontSize: 16.px,
                                  color: ref.read(assignedAtmController).selectedSortBy ==index
                                      ?Colors.white:Color(0XFF737373),
                                ),
                              ),
                              selected: ref.read(assignedAtmController).selectedSortBy == index,
                              onSelected: (bool selected) {
                                setState(() {
                                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                      screen: "Filter List Screen Atm History",
                                      action: "Taped on Owner with value  ${assignedAtmResponse[index].broadCategory ??'No Owner'} Under ATM Owner"
                                  ));
                                    ref.read(assignedAtmController).getAtmSubcategoryFilter(assignedAtmResponse[index].broadCategory!);
                                    ref.read(assignedAtmController).selectedSortBy = (selected ? index : -1);
                                    ref.read(assignedAtmController).notifyListeners();
                                  // ref.read(assignedAtmController).selectedSortBy = (selected ? index : -1);
                                  // ref.read(assignedAtmController).notifyListeners();
                                });
                              },
                            ),

                          );
                        }
                    ),
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
