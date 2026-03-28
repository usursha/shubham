import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';

class AllSortByFilterWidget extends ConsumerStatefulWidget {
  const AllSortByFilterWidget({super.key});

  @override
  _AllSortByFilterWidgetWidgetState createState() =>
      _AllSortByFilterWidgetWidgetState();
}

class _AllSortByFilterWidgetWidgetState
    extends ConsumerState<AllSortByFilterWidget> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Container(
        width: 70.w,
        height: 100.h,
        color: CeColors.whiteColor,
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            Text(
              'Sort By',
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: AppSize.fw600,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Wrap(
              children: List<Widget>.generate(ref
                .watch(targetedMtdCardSampatiController)
                .allSortFilter
                .length,
            (int index) {
              return Padding(
                padding:
                    const EdgeInsets.only(right: 5, bottom: 5),
                child: ChoiceChip(
                  checkmarkColor: ref
                              .watch(
                                  targetedMtdCardSampatiController)
                              .selectedSortFilter ==
                          index
                      ? Colors.white
                      : Color(0XFF737373),
                  showCheckmark: false,
                  selectedColor: Color(0XFFB1000E),
                  label: Text(
                    ref
                        .watch(targetedMtdCardSampatiController)
                        .allSortFilter[index],
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: AppSize.fw400,
                        color: ref
                                    .watch(
                                        targetedMtdCardSampatiController)
                                    .selectedSortFilter ==
                                index
                            ? Colors.white
                            : Color(0XFF737373),
                      ),
                    ),
                  ),
                  selected: ref
                          .watch(targetedMtdCardSampatiController)
                          .selectedSortFilter ==
                      index,
                  onSelected: (bool selected) {
                    setState(() {
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Assigned Atms Sampatti Screen",
                          action: "Sort by item clicked ${ref
                              .watch(targetedMtdCardSampatiController)
                              .allSortFilter[index]}"
                      ));
                      ref
                              .watch(targetedMtdCardSampatiController)
                              .selectedSortFilter =
                          (selected ? index : -1);
                      ref
                          .watch(targetedMtdCardSampatiController)
                          .notifyListeners();
                    });
                  },
                ),
              );
            },
                              ).toList(),
                            ),
          ],
        ));
  }
}
