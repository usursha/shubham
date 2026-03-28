import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionBankFilterWidget extends ConsumerStatefulWidget {
  const TransactionBankFilterWidget({super.key});

  @override
  _AllTransactionBankFilterWidgetState createState() =>
      _AllTransactionBankFilterWidgetState();
}

class _AllTransactionBankFilterWidgetState
    extends ConsumerState<TransactionBankFilterWidget> {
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
                    Text(
                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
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
                        child: SingleChildScrollView(
                      child: Wrap(
                        children: List<Widget>.generate(
                          ref
                              .watch(targetedMtdCardSampatiController)
                              .transactionbankNameFilter
                              .length,
                          (int index) {
                            bool isSelected = ref
                                .watch(targetedMtdCardSampatiController)
                                .selectedIndexTransactionBankFilter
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
                                      .transactionbankNameFilter[index].bank,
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
                                          .selectedIndexTransactionBankFilter
                                          .add(index);
                                      ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionBankString
                                          .add(ref
                                              .read(
                                                  targetedMtdCardSampatiController)
                                              .transactionbankNameFilter[index].bank);
                                    } else {
                                      ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionBankFilter
                                          .remove(index);
                                      ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexTransactionBankString
                                          .remove(ref
                                              .read(
                                                  targetedMtdCardSampatiController)
                                              .transactionbankNameFilter[index]);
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
