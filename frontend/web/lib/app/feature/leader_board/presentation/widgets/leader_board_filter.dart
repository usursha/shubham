import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/range_slider_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/start_end_textfields.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_data_state.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_event.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/city_filter_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/sort_by_leader_board_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/state_filter_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/zone_filter_widget.dart';

import '../../../../../Common_Widgets/loaders.dart';
import 'leader_board_filter_card.dart';

class LeaderBoardFilterWidget extends StatefulWidget {
  LeaderBoardFilterWidget({super.key});

  @override
  State<LeaderBoardFilterWidget> createState() => _LeaderBoardFilterWidgetState();
}

class _LeaderBoardFilterWidgetState extends State<LeaderBoardFilterWidget> {
  TextEditingController cityController = TextEditingController();

  TextEditingController stateController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  late List<({String label, Widget widget})> widgets;
  final startEndKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widgets = [
      (label: "Sort By", widget: const LeaderBoardSortByWidget()),
      (label: "Target Achieved", widget: LeaderBoardTargetAchievedWidget(startEndKey: startEndKey)),
      (label: "Zone", widget: ZoneFilterWidget()),
      (
        label: "State",
        widget: StateFilterWidget(
          stateController: stateController,
        )
      ),
      (label: "City", widget: CityFilterWidget(cityController: cityController)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    print("Widget Build  Build method Calls");
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
        buildWhen: (previous, current) =>
            previous.selectedFilterTab != current.selectedFilterTab || previous.isValid != current.isValid,
        builder: (context, state) {
          if (state.status!.isLoading) {
            return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
          }

          if (state.status!.isError) {
            return SizedBox(height: 100, child: Center(child: Text(state.errorMsg ?? "")));
          }

          if (state.status!.isSuccess) {
            debugPrint(
                "selectedValueTab ${state.loadFilterDataEntity?.targetRange?.minAchieved.toString()} , ${state.loadFilterDataEntity?.targetRange?.maxAchieved.toString()}");

            return LeaderBoardFilterCardWidget(
              isSelectDisabled: !state.isValid,
              selectedFilterTab: state.selectedFilterTab ?? 0,
              onFilterTap: (value) {
                if (state.selectedFilterTab != value && state.isValid) {
                  context.read<LeaderBoardBloc>().add(FilterTabChangeEvent(selectedFilterIndex: value));
                }
              },
              widgets: widgets,
              onSelectTap: () {
                if (state.isValid) {
                  context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent());
                  Navigator.pop(context);
                }
              },
              onClearTap: () {
                cityController.clear();
                stateController.clear();
                context.read<LeaderBoardBloc>().add(ClearFilterEvent());
              },
            );
          }

          return Container();
        });
  }
}

class LeaderBoardTargetAchievedWidget extends StatelessWidget {
  final GlobalKey<FormState> startEndKey;
  LeaderBoardTargetAchievedWidget({super.key, required this.startEndKey});

  // final startController = TextEditingController();
  // final endController = TextEditingController();
  // final _debouncer = Debouncer(milliseconds: 50);

  @override
  Widget build(BuildContext context) {
    print("build called w");
    final leaderboardBloc = context.watch<LeaderBoardBloc>();
    print("build called");
    // var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
    // var min = leaderboardBloc.state.loadFilterDataEntity?.targetRange?.minAchieved?.toDouble();
    // var max = leaderboardBloc.state.loadFilterDataEntity?.targetRange?.maxAchieved?.toDouble();

    return Column(
      children: [
        BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
          builder: (context, state) {
            print("range slider build called");
            if (state.status!.isLoading) {
              return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
            }

            if (state.status!.isError) {
              return SizedBox(height: 100, child: Center(child: Text(state.errorMsg ?? "")));
            }

            if (state.status!.isSuccess) {
              return RangeSliderWrapper(
                label: "Range",
                rangeValue: state.selectedRangeValues!,
                onChanged: (RangeValues val) {
                  state.startController.text = val.start.toStringAsFixed(0);
                  state.endController.text = val.end.toStringAsFixed(0);
                  context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));
                },
              );
            }
            return Container();
          },
        ),

        // Form(
        //   key: startEndKey,
        //   child: Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 12.0),
        //     child: Row(
        //       spacing: 16,
        //       mainAxisAlignment: MainAxisAlignment.start,
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Expanded(
        //           child: TextFieldWrapper(
        //             // formFieldKey: leadstartKey,
        //             focusNode: leaderboardBloc.state.startFocus,
        //             fieldConstraints: const BoxConstraints(
        //               minHeight: 40,
        //             ),
        //             maxLength: 3,
        //             controller: leaderboardBloc.state.startController,
        //             headingText: "Start",
        //             keyboardType: TextInputType.number,
        //             inputFormatters: [
        //               FilteringTextInputFormatter.digitsOnly,
        //             ],
        //             isError: true,
        //             onChanged: (value) {
        //               if (value.isEmpty) {
        //                 leaderboardBloc.state.startController.text = 0.toString();
        //               }
        //               // var isValid = startEndKey.currentState?.validate() ?? false;
        //               // if (isValid) {
        //               // final end = rangeValues.end;
        //               // onChanged.call(start: start);
        //               // onChanged.call(RangeValues(start, end));
        //
        //               // final leaderboardBloc = context.read<LeaderBoardBloc>();
        //               var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
        //
        //               var val = RangeValues(double.parse(value) ?? currentRangeValues!.start,
        //                   double.parse(leaderboardBloc.state.endController.text) ?? currentRangeValues!.end);
        //               print("Range Values $val");
        //               leaderboardBloc.add(SelectedRangeChangeEvent(selectedFilterTab: val));
        //               // }
        //             },
        //             validator: (val) {
        //               final start = double.tryParse(val ?? '');
        //               final end = double.tryParse(leaderboardBloc.state.endController.text);
        //               if (start == null) return null;
        //               if (start < 0) return 'Start value must be greater than 0';
        //               if (end != null && start > end) {
        //                 return 'Start value cannot be greater than end value';
        //               }
        //               return null;
        //             },
        //           ),
        //         ),
        //         Expanded(
        //           child: TextFieldWrapper(
        //             fieldConstraints: const BoxConstraints(
        //               minHeight: 40,
        //             ),
        //             // formFieldKey: endKey,
        //             controller: leaderboardBloc.state.endController,
        //             focusNode: leaderboardBloc.state.endFocus,
        //             headingText: "End",
        //             keyboardType: TextInputType.number,
        //             inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        //             isError: true,
        //             maxLength: 3,
        //             onChanged: (value) {
        //               if (value.isEmpty) {
        //                 leaderboardBloc.state.endController.text = 200.toString();
        //               }
        //               var isValid = startEndKey.currentState?.validate() ?? false;
        //               // isValidValue?.call(isValid);
        //
        //               if (isValid) {
        //                 // final start = rangeValues.start;
        //                 final end = double.tryParse(value) ?? 200;
        //                 // onChanged.call(end: end);
        //
        //                 // onChanged.call(RangeValues(start, end));
        //                 final leaderboardBloc = context.read<LeaderBoardBloc>();
        //                 var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
        //
        //                 var val = RangeValues(
        //                     double.parse(leaderboardBloc.state.startController.text) ?? currentRangeValues!.start,
        //                     double.parse(value) ?? currentRangeValues!.end);
        //                 print("Range Values $val");
        //                 context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));
        //               }
        //             },
        //             validator: (val) {
        //               final start = double.tryParse(leaderboardBloc.state.startController.text);
        //               final end = double.tryParse(val ?? '');
        //               if (end == null) return null;
        //               if (end < 200) return 'Value must be between 0 and 200';
        //               if (end > 200) return 'Value must be between 0 and 200';
        //               if (start != null && end < start) {
        //                 return 'End value must be greater than start value';
        //               }
        //               return null;
        //             },
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // )
        Form(
          key: startEndKey,
          onChanged: () {
            leaderboardBloc.add(IsValidFilterEvent(isValid: startEndKey.currentState?.validate() ?? false));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFieldWrapper(
                    maxLength: 3,
                    focusNode: leaderboardBloc.state.startFocus,
                    controller: leaderboardBloc.state.startController,
                    validator: (val) {
                      final start = double.tryParse(val ?? '');
                      final end = double.tryParse(leaderboardBloc.state.endController.text);
                      if (start == null) return null;
                      if (start < 0) return 'Start value must be greater than 0';
                      if (end != null && start > end) {
                        return 'Start value cannot be greater than end value';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      // final leaderboardBloc = context.read<LeaderBoardBloc>();
                      // var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
                      //
                      // var val = RangeValues(double.parse(value) ?? currentRangeValues!.start,
                      //     double.parse(leaderboardBloc.state.endController.text) ?? currentRangeValues!.end);
                      // print("Range Values $val");
                      // context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));

                      if (value.isEmpty) {
                        leaderboardBloc.state.startController.text = 0.toString();
                      }
                      var isValid = startEndKey.currentState?.validate() ?? false;
                      if (isValid) {
                        final start = double.tryParse(value) ?? 0;

                        // final end = rangeValues.end;
                        // onChanged.call(start: start);
                        // onChanged.call(RangeValues(start, end));

                        // final leaderboardBloc = context.read<LeaderBoardBloc>();
                        // var currentRangeValues = leaderboardBloc.state.selectedRangeValues;

                        var val = RangeValues(start, double.parse(leaderboardBloc.state.endController.text));
                        print("Range Values $val");
                        leaderboardBloc.add(SelectedRangeChangeEvent(selectedFilterTab: val));
                      }
                    },
                  ),
                ),
                Expanded(
                  child: TextFieldWrapper(
                    maxLength: 3,
                    focusNode: leaderboardBloc.state.endFocus,
                    controller: leaderboardBloc.state.endController,
                    onChanged: (value) {
                      // final leaderboardBloc = context.read<LeaderBoardBloc>();
                      // var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
                      //
                      // var val = RangeValues(
                      //     double.parse(leaderboardBloc.state.startController.text) ?? currentRangeValues!.start,
                      //     double.parse(value) ?? currentRangeValues!.end);
                      // print("Range Values $val");
                      // context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));

                      if (value.isEmpty) {
                        leaderboardBloc.state.endController.text = 200.toString();
                      }
                      var isValid = startEndKey.currentState?.validate() ?? false;
                      // isValidValue?.call(isValid);

                      if (isValid) {
                        // final start = rangeValues.start;
                        final end = double.tryParse(value) ?? 200;
                        // onChanged.call(end: end);

                        // onChanged.call(RangeValues(start, end));
                        final leaderboardBloc = context.read<LeaderBoardBloc>();
                        var currentRangeValues = leaderboardBloc.state.selectedRangeValues;

                        var val = RangeValues(
                            double.parse(leaderboardBloc.state.startController.text) ?? currentRangeValues!.start,
                            end ?? currentRangeValues!.end);
                        print("Range Values $val");
                        context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));
                      }
                    },
                    validator: (val) {
                      final start = double.tryParse(leaderboardBloc.state.startController.text);
                      final end = double.tryParse(val ?? '');
                      if (end == null) return null;
                      if (end < 0) return 'Value must be between 0 and 200';
                      if (end > 200) return 'Value must be between 0 and 200';
                      if (start != null && end < start) {
                        return 'End value must be greater than start value';
                      }
                      return null;
                    },
                  ),
                )
              ],
            ),
          ),
        ),
        // StartEndTextFieldsWrapper(
        //   maxLength: 3,
        //   startNode: leaderboardBloc.state.startFocus,
        //   endNode: leaderboardBloc.state.endFocus,
        //   rangeValues: currentRangeValues!,
        //   startInitialValue: min!,
        //   endInitialValue: max!,
        //   onChanged: ({double? start, double? end}) {
        //     final leaderboardBloc = context.read<LeaderBoardBloc>();
        //     var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
        //
        //     print("On changed $start, $end");
        //     var val = RangeValues(start ?? currentRangeValues!.start, end ?? currentRangeValues!.end);
        //     print("Range Values $val");
        //     context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));
        //   },
        //   startController: leaderboardBloc.state.startController,
        //   endController: leaderboardBloc.state.endController,
        //   isValidValue: (bool val) {},
        // ),
        // BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
        //   buildWhen: (previous, current) => false,
        //   builder: (context, state) {
        //     print("build called");
        //     var currentRangeValues = state.selectedRangeValues;
        //     var min = state.loadFilterDataEntity?.targetRange?.minAchieved?.toDouble();
        //     var max = state.loadFilterDataEntity?.targetRange?.maxAchieved?.toDouble();
        //
        //     return StartEndTextFieldsWrapper(
        //       maxLength: 3,
        //       rangeValues: currentRangeValues!,
        //       startInitialValue: min!,
        //       endInitialValue: max!,
        //       onChanged: ({double? start, double? end}) {
        //         // final leaderboardBloc = context.read<LeaderBoardBloc>();
        //         // var currentRangeValues = leaderboardBloc.state.selectedRangeValues;
        //
        //         print("On changed $start, $end");
        //         var val = RangeValues(start ?? currentRangeValues!.start, end ?? currentRangeValues!.end);
        //         print("Range Values $val");
        //         context.read<LeaderBoardBloc>().add(SelectedRangeChangeEvent(selectedFilterTab: val));
        //       },
        //       startController: state.startController,
        //       endController: state.endController,
        //       isValidValue: (bool val) {},
        //     );
        //   },
        // ),
      ],
    );
  }
}

class LeaderBoardSortByWidget extends StatelessWidget {
  const LeaderBoardSortByWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
      builder: (context, state) {
        var selectedSortId = state.selectedSortId;

        return SortByLeaderBoardWidget(
          sortingDataList: state.loadFilterDataEntity?.sortFilterList,
          selectedSortId: selectedSortId == null ? 1 : int.parse(selectedSortId),
          onTap: (val) {
            debugPrint("onChanged val $val");
            context.read<LeaderBoardBloc>().add(SelectedSortIdChangeEvent(selectedSortId: val.toString()));
          },
        );
      },
    );
  }
}
