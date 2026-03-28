import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class UptimeSortByFilterWidget extends ConsumerStatefulWidget {
  const UptimeSortByFilterWidget({super.key});

  @override
  _UptimeSortByFilterWidgetWidgetState createState() =>
      _UptimeSortByFilterWidgetWidgetState();
}

class _UptimeSortByFilterWidgetWidgetState
    extends ConsumerState<UptimeSortByFilterWidget> {
  @override
  Widget build(BuildContext context) {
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
                    Expanded(
                        child: Wrap(
                      children: List<Widget>.generate(
                        ref
                            .watch(targetedMtdCardSampatiController)
                            .uptimeSortFilter
                            .length,
                        (int index) {
                          return Padding(
                            padding:
                                const EdgeInsets.only(right: 5, bottom: 5),
                            child: ChoiceChip(
                              checkmarkColor: ref
                                          .watch(
                                              targetedMtdCardSampatiController)
                                          .selectedIndexUptimeSortFilter ==
                                      index
                                  ? Colors.white
                                  : Color(0XFF737373),
                              showCheckmark: false,
                              selectedColor: Color(0XFFB1000E),
                              label: Text(
                                ref
                                    .watch(targetedMtdCardSampatiController)
                                    .uptimeSortFilter[index],
                                style: GoogleFonts.lato(
                                  textStyle: TextStyle(
                                    fontSize: 16,
                                    fontWeight: AppSize.fw400,
                                    color: ref
                                                .watch(
                                                    targetedMtdCardSampatiController)
                                                .selectedIndexUptimeSortFilter ==
                                            index
                                        ? Colors.white
                                        : Color(0XFF737373),
                                  ),
                                ),
                              ),
                              selected: ref
                                      .watch(targetedMtdCardSampatiController)
                                      .selectedIndexUptimeSortFilter ==
                                  index,
                              onSelected: (bool selected) {
                                setState(() {
                                  ref
                                          .watch(targetedMtdCardSampatiController)
                                          .selectedIndexUptimeSortFilter =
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
                    )),
                  ],
                ))),
      ],
    );
  }
}
