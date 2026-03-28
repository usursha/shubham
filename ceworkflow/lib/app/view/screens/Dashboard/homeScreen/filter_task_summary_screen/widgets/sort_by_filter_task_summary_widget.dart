import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class SortByFilterWidget extends ConsumerStatefulWidget {
  const SortByFilterWidget({super.key});

  @override
  ConsumerState<SortByFilterWidget> createState() => _SortByFilterWidgetState();
}

class _SortByFilterWidgetState extends ConsumerState<SortByFilterWidget> {
  // int _selectedIndex = 0;
  List<String> _options = [
    'Relevant',
    'Newest',
    'Oldest',
    'High Priority',
    'Low Priority',
  ];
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
                        child: Container(
                      //width: 82.px,
                      height: 29.px,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                      child: Wrap(
                        children: List<Widget>.generate(
                          _options.length,
                          (int index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.only(right: 10, bottom: 10),
                              child: ChoiceChip(
                                checkmarkColor: ref
                                            .read(homeScreenController)
                                            .selectedSortBy ==
                                        index
                                    ? Colors.white
                                    : Color(0XFF737373),
                                backgroundColor: Colors.white,
                                showCheckmark: false,
                                selectedColor: Color(0XFFB1000E),
                                label: Text(
                                  _options[index],
                                  style: GoogleFonts.lato(
                                    textStyle: TextStyle(
                                      fontSize: 16,
                                      fontWeight: AppSize.fw400,
                                      color: ref
                                                  .read(homeScreenController)
                                                  .selectedSortBy ==
                                              index
                                          ? Colors.white
                                          : Color(0XFF737373),
                                    ),
                                  ),
                                ),
                                selected: ref
                                        .read(homeScreenController)
                                        .selectedSortBy ==
                                    index,
                                onSelected: (bool selected) {
                                  setState(() {
                                    ref
                                            .read(homeScreenController)
                                            .selectedSortBy =
                                        (selected ? index : -1);
                                    ref
                                        .read(homeScreenController)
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
