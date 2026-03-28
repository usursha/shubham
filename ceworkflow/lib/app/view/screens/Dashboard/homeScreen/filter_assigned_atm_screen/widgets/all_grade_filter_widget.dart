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

class AllGradeFilterWidget extends ConsumerStatefulWidget {
  const AllGradeFilterWidget({super.key});

  @override
  _AllGradeFilterWidgetState createState() => _AllGradeFilterWidgetState();
}

class _AllGradeFilterWidgetState extends ConsumerState<AllGradeFilterWidget> {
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
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmGrade, 'Grade')}',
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
                .gradeFilter
                .length,
            (int index) {
              bool isSelected = ref
                  .watch(targetedMtdCardSampatiController)
                  .selectedGradeFilter
                  .contains(ref
                  .watch(targetedMtdCardSampatiController)
                  .gradeFilter[index].grade);
              return Padding(
                padding: const EdgeInsets.only(right: 5, bottom: 5),
                child: ChoiceChip(
                  checkmarkColor: isSelected ? Colors.white : Color(0XFF737373),
                  showCheckmark: false,
                  selectedColor: Color(0XFFB1000E),
                  label: Text(
                    ref.watch(targetedMtdCardSampatiController).gradeFilter[index].grade,
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: AppSize.fw400,
                        color: isSelected
                            ? Colors.white
                            : Color(0XFF737373),
                      ),
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (bool selected) {
                    setState(() {
                      if (selected) {
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Assigned Atms Sampatti Screen Filter",
                            action: "Selected the grade ${ref.watch(targetedMtdCardSampatiController).gradeFilter[index].grade}"
                        ));
                        ref.watch(targetedMtdCardSampatiController).selectedGradeFilter.add(ref.read(targetedMtdCardSampatiController).gradeFilter[index].grade);
                      } else {
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Assigned Atms Sampatti Screen Filter",
                            action: "UnSelected the grade ${ref.watch(targetedMtdCardSampatiController).gradeFilter[index].grade}"
                        ));
                        ref
                            .watch(targetedMtdCardSampatiController)
                            .selectedGradeFilter
                            .remove(ref.read(targetedMtdCardSampatiController).gradeFilter[index].grade);
                      }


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
