import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionLocationFilterWidget extends ConsumerStatefulWidget {
  const TransactionLocationFilterWidget({super.key});

  @override
  _TransactionLocationFilterWidgetState createState() =>
      _TransactionLocationFilterWidgetState();
}

class _TransactionLocationFilterWidgetState
    extends ConsumerState<TransactionLocationFilterWidget> {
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
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsLocation, 'Location')}",
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: AppSize.fw600,
                            color: Color(0XFF2D2D2D),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Expanded(
                        child: SingleChildScrollView(
                      child: Wrap(
                        children: List<Widget>.generate(
                          ref
                              .watch(targetedMtdCardSampatiController)
                              .transactionLocationFilter
                              .length,
                          (int index) {
                            bool isSelected = ref
                                .watch(targetedMtdCardSampatiController)
                                .selectedIndexTransactionLocationFilter
                                .contains(index);
                            return Padding(
                              padding:
                                  const EdgeInsets.only(right: 5, bottom: 5),
                              child: ChoiceChip(
                                checkmarkColor: isSelected
                                    ? Colors.white
                                    : Color(0XFF737373),
                                showCheckmark: false,
                                selectedColor: Color(0XFFB1000E),
                                label: Text(
                                  ref
                                      .watch(targetedMtdCardSampatiController)
                                      .transactionLocationFilter[index].siteName,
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
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionLocationFilter
                                          .add(index);
                                      ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionLocationString
                                          .add(ref
                                              .read(
                                                  targetedMtdCardSampatiController)
                                              .transactionLocationFilter[index].siteName);
                                    } else {
                                      ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionLocationFilter
                                          .remove(index);
                                      ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionLocationString
                                          .remove(ref
                                              .read(
                                                  targetedMtdCardSampatiController)
                                              .transactionLocationFilter[index]);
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
                    )),
                  ],
                ))),
      ],
    );
  }
}
