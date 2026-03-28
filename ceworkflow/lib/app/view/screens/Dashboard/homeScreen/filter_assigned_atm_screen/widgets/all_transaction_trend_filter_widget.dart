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

class AllTransactionTrendFilterWidget extends ConsumerStatefulWidget {
  const AllTransactionTrendFilterWidget({super.key});

  @override
  _AllTransactionTrendFilterWidgetWidgetState createState() =>
      _AllTransactionTrendFilterWidgetWidgetState();
}

class _AllTransactionTrendFilterWidgetWidgetState
    extends ConsumerState<AllTransactionTrendFilterWidget> {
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
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmTransactionTrend, 'Transaction Trend')}',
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
                      .transactionTrendFilter
                      .length,
                  (int index) {
                    return Padding(
                      padding:
                          const EdgeInsets.only(right: 5, bottom: 5),
                      child: ChoiceChip(
                        checkmarkColor: ref
                            .watch(
                            targetedMtdCardSampatiController)
                            .selectedTransactionTrendFilter == null ? Colors.white : ref
                                    .watch(
                                        targetedMtdCardSampatiController)
                                    .selectedTransactionTrendFilter!.value ==
                            ref
                                .watch(targetedMtdCardSampatiController)
                                .transactionTrendFilter[index]
                            ? Colors.white
                            : Color(0XFF737373),
                        showCheckmark: false,
                        selectedColor: Color(0XFFB1000E),
                        label: Text(
                          ref
                              .watch(targetedMtdCardSampatiController)
                              .transactionTrendFilter[index].value,
                          style: GoogleFonts.lato(
                            textStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: ref
                                  .watch(
                                  targetedMtdCardSampatiController)
                                  .selectedTransactionTrendFilter == null ? Color(0XFF737373) : ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedTransactionTrendFilter!.value ==
                                  ref
                                      .watch(targetedMtdCardSampatiController)
                                      .transactionTrendFilter[index].value
                                  ? Colors.white
                                  : Color(0XFF737373),
                            ),
                          ),
                        ),
                        selected: ref
                            .watch(targetedMtdCardSampatiController)
                            .selectedTransactionTrendFilter == null ? false : ref
                                .watch(targetedMtdCardSampatiController)
                                .selectedTransactionTrendFilter!.value ==
                            ref
                                .watch(targetedMtdCardSampatiController)
                                .transactionTrendFilter[index].value,
                        onSelected: (bool selected) {
                          setState(() {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Assigned Atms Sampatti Screen Filter",
                                action: "Selected the transaction trend ${ref
                                    .watch(targetedMtdCardSampatiController)
                                    .transactionTrendFilter[index].value}"
                            ));
                            ref
                                    .watch(targetedMtdCardSampatiController)
                                    .selectedTransactionTrendFilter =
                                (selected ? ref
                                    .watch(targetedMtdCardSampatiController)
                                    .transactionTrendFilter[index] : null);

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
        ));
  }
}
