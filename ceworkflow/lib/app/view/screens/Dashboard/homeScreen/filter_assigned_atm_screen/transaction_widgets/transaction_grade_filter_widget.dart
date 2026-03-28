import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionGradeFilterWidget extends ConsumerStatefulWidget {
  const TransactionGradeFilterWidget({super.key});

  @override
  _TransactionGradeFilterWidgetState createState() =>
      _TransactionGradeFilterWidgetState();
}

class _TransactionGradeFilterWidgetState
    extends ConsumerState<TransactionGradeFilterWidget> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Column(
      children: [
        Expanded(
            child: Container(
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 2),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 18,
                    ),
                    Text(
                      "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmGrade, 'Grade')}",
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
                    Expanded(
                        child: Wrap(
                      children: List<Widget>.generate(
                        ref
                            .watch(targetedMtdCardSampatiController)
                            .transactionGradeFilter
                            .length,
                        (int index) {
                          bool isSelected = ref
                              .watch(targetedMtdCardSampatiController)
                              .selectedIndexTransactionGradeFilter
                              .contains(index);
                          return Padding(
                            padding:
                                const EdgeInsets.only(right: 5, bottom: 5),
                            child: ChoiceChip(
                              checkmarkColor:
                                  isSelected ? Colors.white : Color(0XFF737373),
                              showCheckmark: false,
                              selectedColor: Color(0XFFB1000E),
                              label: Text(
                                ref
                                    .watch(targetedMtdCardSampatiController)
                                    .transactionGradeFilter[index].grade,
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
                                    ref
                                        .watch(targetedMtdCardSampatiController)
                                        .selectedIndexTransactionGradeFilter
                                        .add(index);
                                    ref
                                        .watch(targetedMtdCardSampatiController)
                                        .selectedIndexTransactionGradeString
                                        .add(ref
                                            .read(
                                                targetedMtdCardSampatiController)
                                            .transactionGradeFilter[index].grade);
                                  } else {
                                    ref
                                        .watch(targetedMtdCardSampatiController)
                                        .selectedIndexTransactionGradeFilter
                                        .remove(index);
                                    ref
                                        .watch(targetedMtdCardSampatiController)
                                        .selectedIndexTransactionGradeString
                                        .remove(ref
                                            .read(
                                                targetedMtdCardSampatiController)
                                            .transactionGradeFilter[index]);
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
                    )),
                  ],
                ))),
      ],
    );
  }
}
