import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';
import '../../../../../../view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';

class AtmSubCategoryFilter extends ConsumerStatefulWidget {
  const AtmSubCategoryFilter({super.key});

  @override
  ConsumerState<AtmSubCategoryFilter> createState() =>
      _AtmSubCategoryFilterState();
}

class _AtmSubCategoryFilterState extends ConsumerState<AtmSubCategoryFilter> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Sub- Category',
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16,
                    color: Color(0XFF2D2D2D),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),

                ref
                    .read(assignedAtmController)
                    .atmSubCategoryModel == null ? NoDataFoundWidget() :
                Expanded(
                    child: Wrap(
                  children: List<Widget>.generate(
                        ref
                        .read(assignedAtmController)
                        .atmSubCategoryModel!
                        .length,
                    (int index) {
                      return Padding(
                        padding:
                            const EdgeInsets.only(right: 10, bottom: 10),
                        child: ChoiceChip(
                          checkmarkColor: ref
                                      .read(assignedAtmController)
                                      .selectedSortBy ==
                                  index
                              ? Colors.white
                              : Color(0XFF737373),
                          showCheckmark: false,
                          selectedColor: Color(0XFFB1000E),
                          label: Text(
                            ref
                                        .read(assignedAtmController)
                                        .atmSubCategoryModel![index]
                                        .subcallype! ==
                                    null
                                ? "NO Data Found!!"
                                : ref
                                    .read(assignedAtmController)
                                    .atmSubCategoryModel![index]
                                    .subcallype!,
                            style: TextStyleWrapper.textStyle400(
                              fontSize: 16.px,
                              color: ref
                                          .read(assignedAtmController)
                                          .selectedSortBy ==
                                      index
                                  ? Colors.white
                                  : Color(0XFF737373),
                            ),
                          ),
                          selected: ref
                                  .read(assignedAtmController)
                                  .selectedSortBy ==
                              index,
                          onSelected: (bool selected) {
                            setState(() {
                              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                  screen: "Filter List Screen Atm History",
                                  action: "Taped on ${ref
                                      .read(assignedAtmController)
                                      .atmSubCategoryModel![index]
                                      .subcallype ?? "No Data Found"} under sub-category"
                              ));
                              ref
                                  .read(assignedAtmController)
                                  .selectedSortBy = (selected ? index : -1);
                              ref
                                  .read(assignedAtmController)
                                  .notifyListeners();
                            });
                          },
                        ),
                      );
                    },
                  ).toList(),
                )),
              ],
            ),
          ),
        )
      ],
    );
  }
}
