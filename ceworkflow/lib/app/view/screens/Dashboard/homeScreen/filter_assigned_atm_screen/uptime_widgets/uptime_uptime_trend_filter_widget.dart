import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class UptimeUptimeTrendFilterWidget extends ConsumerStatefulWidget {
  const UptimeUptimeTrendFilterWidget({super.key});

  @override
  _UptimeUptimeTrendFilterWidgetState createState() =>
      _UptimeUptimeTrendFilterWidgetState();
}

class _UptimeUptimeTrendFilterWidgetState
    extends ConsumerState<UptimeUptimeTrendFilterWidget> {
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
                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmUptimeTrend, 'Uptime Trend')}',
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
                              .uptimeUptimeTrendFliter
                              .length,
                          (int index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.only(right: 5, bottom: 5),
                              child: ChoiceChip(
                                checkmarkColor: ref
                                    .watch(targetedMtdCardSampatiController)
                                    .uptimeUptimeTrendFliter == null ? Color(0XFF737373) : ref
                                            .watch(
                                                targetedMtdCardSampatiController)
                                            .selectedIndexUptimeUptimeTrendFilter ==
                                    ref
                                        .watch(targetedMtdCardSampatiController)
                                        .uptimeUptimeTrendFliter[index]
                                    ? Colors.white
                                    : Color(0XFF737373),
                                showCheckmark: false,
                                selectedColor: Color(0XFFB1000E),
                                label: Text(
                                  ref
                                      .watch(targetedMtdCardSampatiController)
                                      .uptimeUptimeTrendFliter[index].value,
                                  style: GoogleFonts.lato(
                                    textStyle: TextStyle(
                                      fontSize: 16,
                                      fontWeight: AppSize.fw400,
                                      color: ref
                                          .watch(targetedMtdCardSampatiController)
                                          .uptimeUptimeTrendFliter == null ? Color(0XFF737373) : ref
                                                  .watch(
                                                      targetedMtdCardSampatiController)
                                                  .selectedIndexUptimeUptimeTrendFilter ==
                                          ref
                                              .watch(targetedMtdCardSampatiController)
                                              .uptimeUptimeTrendFliter[index]
                                          ? Colors.white
                                          : Color(0XFF737373),
                                    ),
                                  ),
                                ),
                                selected: ref
                                    .watch(targetedMtdCardSampatiController)
                                    .uptimeUptimeTrendFliter == null ? false : ref
                                        .watch(targetedMtdCardSampatiController)
                                        .selectedIndexUptimeUptimeTrendFilter ==
                                    ref
                                        .watch(targetedMtdCardSampatiController)
                                        .uptimeUptimeTrendFliter[index],
                                onSelected: (bool selected) {
                                  setState(() {
                                    ref
                                            .watch(targetedMtdCardSampatiController)
                                            .selectedIndexUptimeUptimeTrendFilter =
                                        (selected ? ref
                                            .watch(targetedMtdCardSampatiController)
                                            .uptimeUptimeTrendFliter[index] : null);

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
