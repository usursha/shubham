import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/dropdown1_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/search_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/segment_tab_wrapper.dart';
import 'package:flutter_framework/app/feature/title_value_wrapper/title_value_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/outlined_flat_button.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_data_state.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_event.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/customDropDown.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/searchable_icon_dropdown.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/table_widget.dart';

import '../../../../../Common_Widgets/filter_widgets/filter_button.dart';
import '../../../../../Common_Widgets/loaders.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';
import '../../../my_scorecard/presentation/widgets/scorecard_filter.dart';
import 'download_options_widget.dart';
import 'leader_board_filter.dart';
import 'leader_board_filter_enum.dart';

class TopHeaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext buildContext) {
    final monthYearController = TextEditingController();

    TextEditingController searchController = TextEditingController();

    int? sliding = 0;
    final leaderBoardBloc = LeaderBoardBloc(
        leaderBoardUc: serviceLocator(),
        monthListUseCase: serviceLocator(),
        searchItemDataUseCase: serviceLocator(),
        filterDataUseCase: serviceLocator(),
        downloadDataUseCase: serviceLocator(),
        downloadCsvDataUseCase: serviceLocator());

    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => leaderBoardBloc
              ..add(MonthListEvent())
              ..add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none)),
          ),
        ],
        child: Scaffold(
            backgroundColor: ColorWrapper.controlBGColor,
            floatingActionButton: BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
              return Stack(
                children: [
                  if (!state.isFloatIcon)
                    Positioned(
                      bottom: 1.px,
                      right: 70.px,
                      child: DownloadOptions(
                        isLoadingXls: state.downloadExcelFileStatus!.isLoading,
                        isLoadingCsv: state.downloadCsvFileStatus!.isLoading,
                        onDownloadXls: () {
                          context.read<LeaderBoardBloc>().add(DownloadFileEvent());
                        },
                        onDownloadCsv: () {
                          context.read<LeaderBoardBloc>().add(DownloadCsvFileEvent());
                        },
                      ),
                    ),
                  Positioned(
                    bottom: 1.px,
                    right: 10.px,
                    child: FloatingActionButtonWidget(
                      isFloatIcon: state.isFloatIcon,
                      onPressed: () {
                        context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: !state.isFloatIcon));
                      },
                    ),
                  ),
                ],
              );
            }),
            body: Padding(
              padding: EdgeInsets.only(right: 16.0, left: 16.0, top: 24.px),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Leaderboard",
                            style: TextStyleWrapper.textStyle600(color: ColorWrapper.blackColor1, fontSize: 20),
                          ),
                          BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
                            if (state.leaderBoardDataStatus!.isLoading) {
                              return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
                            }

                            if (state.leaderBoardDataStatus!.isError) {
                              return SizedBox(height: 100, child: Center(child: Text(state.errorMsg ?? "")));
                            }

                            if (state.leaderBoardDataStatus!.isSuccess) {
                              return TitleValueWrapper(
                                title: 'Total Top Performers: ',
                                value: state.leaderBoardEntity?.totalCount == null
                                    ? '0'
                                    : (state.leaderBoardEntity?.totalCount.toString() ?? "0"),
                              );
                            }

                            return Container();
                          }),
                        ],
                      ),
                      Text(
                        "View the top-ranking individuals from across India, ranked by their performance achievements.",
                        style: TextStyleWrapper.textStyle400(color: ColorWrapper.greyColorLight, fontSize: 15),
                      ),
                    ],
                  ),
                  const Gap(16),
                  Row(
                    children: [
                      //TextButton.icon(onPressed: (){}, label: label)
                      BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                        builder: (context, state) {
                          print("Build method Calls");
                          return FilterButtonWidget(
                            onTap: state.status!.isLoading
                                ? null
                                : () {
                                    context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
                                    showDialog(
                                      context: buildContext,
                                      barrierDismissible: false,
                                      builder: (context) {
                                        print("Builder  Build method Calls");
                                        return AlertDialog(
                                          contentPadding: EdgeInsets.zero,
                                          backgroundColor: ColorWrapper.whiteColor,
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                          content: MultiBlocProvider(
                                            providers: [
                                              BlocProvider.value(
                                                value: leaderBoardBloc,
                                              ),
                                            ],
                                            child: LeaderBoardFilterWidget(),
                                          ),
                                        );
                                      },
                                    );
                                  },
                            filterCount: state.applyFilterCount,
                          );
                        },
                      ),
                      const Gap(12),

                      BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
                        debugPrint("monthList state ${state.searchItemStatus}");
                        if (state.searchItemStatus!.isLoading) {
                          return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
                        }

                        if (state.searchItemStatus!.isError) {
                          return SizedBox(height: 40, child: Center(child: Text(state.errorMsg ?? "")));
                        }

                        if (state.searchItemStatus!.isSuccess) {
                          // monthYearController.text = state.searchItem ?? "";
                          return AutocompleteTextFieldWrapper(
                            items: state.searchItemEntity!.searchItemDataList.map((e) {
                              return DropdownModel(title: e.fullName ?? "", value: e.fullName ?? "");
                            }).toList(),
                            onFieldSubmitted: (String value) {
                              //  if (value.isNotEmpty) {
                              context.read<LeaderBoardBloc>().add(SearchedItemEvent(searchItem: value));
                              //}
                              context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent(searchParameter: value));
                              context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
                            },
                            onChanged: (e) {
                              monthYearController.text = e.value;

                              if (e.value.isNotEmpty) {
                                context.read<LeaderBoardBloc>().add(SearchedItemEvent(searchItem: e.value));
                              }
                              context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent(searchParameter: e.value));
                              context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
                            },
                            controller: monthYearController,
                            hintText: "Search",
                          );
                        }

                        return Container();
                      }),
                      const Spacer(),
                      BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                          //bloc: leaderBoardBloc,
                          builder: (context, state) {
                        print("monthListStatus ${state.monthListStatus}");
                        if (state.monthListStatus!.isLoading) {
                          return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
                        }

                        if (state.monthListStatus!.isError) {
                          return SizedBox(height: 40, child: Center(child: Text(state.errorMsg ?? "")));
                        }

                        if (state.monthListStatus!.isSuccess) {
                          //print("state.selectedMonth ${state.selectedMonth}");
                          return CustomDropdown(
                              borderColor: ColorWrapper.brandControlBackgroundColor,
                              leadingIcon: Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: SvgPicture.asset("assets/images/calender_icon.svg"),
                              ),
                              trailingIcon: Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: SvgPicture.asset("assets/images/dropdown_icon.svg")),
                              selectedItem: state.selectedMonth,
                              items: state.monthListEntity!.monthModelList.map((e) {
                                return e.displayMonth;
                              }).toList(),
                              onChanged: (e) {
                                if (state.selectedMonth != e) {
                                  monthYearController.clear();
                                }
                                context.read<LeaderBoardBloc>().add(MonthChangeEvent(selectedMonth: e));
                                context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent());
                                context.read<LeaderBoardBloc>().add(SearchItemEvent());
                                context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
                              },
                              width: 144);
                        }

                        return Container();
                      }),
                      const Gap(10),
                      BlocConsumer<LeaderBoardBloc, LeaderBoardState>(listener: (context, state) {
                        //context.read<LeaderBoardBloc>().add(RoleChangeEvent(slidingIndex: value));
                      }, builder: (context, state) {
                        return SizedBox(
                          width: 360,
                          height: 40,
                          child: CupertinoSlidingSegmentedControl<int>(
                            padding: EdgeInsets.zero,
                            backgroundColor: ColorWrapper.whiteColor,
                            thumbColor: ColorWrapper.onLayerInteractive,
                            //proportionalWidth: true,
                            children: {
                              0: customTabWidget(title: "CE", selectedIndex: 0, sliding: state.slidingIndex),
                              1: customTabWidget(title: "CM", selectedIndex: 1, sliding: state.slidingIndex),
                              2: customTabWidget(title: "SCM", selectedIndex: 2, sliding: state.slidingIndex),
                              3: customTabWidget(title: "ZH", selectedIndex: 3, sliding: state.slidingIndex),
                            },
                            groupValue: state.slidingIndex,
                            onValueChanged: (int? value) {
                              if (state.slidingIndex != value) {
                                monthYearController.clear();
                              }
                              context.read<LeaderBoardBloc>().add(ClearFilterEvent());
                              context.read<LeaderBoardBloc>().add(RoleChangeEvent(slidingIndex: value));
                              context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent());
                              context.read<LeaderBoardBloc>().add(SearchItemEvent());
                              context
                                  .read<LeaderBoardBloc>()
                                  .add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
                              context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                  const Gap(10),
                  Text(
                    "*The reward includes an incentive along with a three-month consistency bonus.",
                    style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.chartIndigo),
                  ),
                  //  if(monthYearController.text.isNotEmpty)
                  BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                      //bloc: leaderBoardBloc,
                      builder: (context, state) {
                    // print("state.selectedMonth ${state.selectedMonth}");
                    if (monthYearController.text.isNotEmpty) {
                      if (state.leaderBoardDataStatus!.isLoading) {
                        return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
                      }
                      //
                      if (state.leaderBoardDataStatus!.isError) {
                        return SizedBox(height: 40, child: Center(child: Text(state.errorMsg ?? "")));
                      }

                      if (state.leaderBoardDataStatus!.isSuccess || state.recordStatus!.isSuccess) {
                        int? data = state.leaderBoardEntity?.leaderBoardDataList
                                ?.fold(0, (sum, item) => sum! + (item.children?.length ?? 0)) ??
                            0;
                        return resultsCountWidget(personCount: data ?? 0);
                      }
                    }

                    return const SizedBox.shrink();
                  }),
                  const Gap(10),
                  const CustomTableWidget()
                ],
              ),
            )

            // BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
            //   return GestureDetector(
            //     onTap: () {
            //       context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
            //     },
            //     child: Padding(
            //       padding: EdgeInsets.only(right: 16.0, left: 16.0, top: 24.px),
            //       child: Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           Column(
            //             mainAxisSize: MainAxisSize.min,
            //             mainAxisAlignment: MainAxisAlignment.start,
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //               Row(
            //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //                 crossAxisAlignment: CrossAxisAlignment.start,
            //                 children: [
            //                   Text(
            //                     "Leaderboard",
            //                     style: TextStyleWrapper.textStyle600(color: ColorWrapper.blackColor1, fontSize: 20),
            //                   ),
            //                   BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
            //                     if (state.leaderBoardDataStatus!.isLoading) {
            //                       return const SizedBox(
            //                           height: 30, width: 30, child: Center(child: SmallCircularLoader()));
            //                     }
            //
            //                     if (state.leaderBoardDataStatus!.isError) {
            //                       return SizedBox(height: 100, child: Center(child: Text(state.errorMsg ?? "")));
            //                     }
            //
            //                     if (state.leaderBoardDataStatus!.isSuccess) {
            //                       return TitleValueWrapper(
            //                         title: 'Total Top Performers: ',
            //                         value: state.leaderBoardEntity?.totalCount == null
            //                             ? '0'
            //                             : (state.leaderBoardEntity?.totalCount.toString() ?? "0"),
            //                       );
            //                     }
            //
            //                     return Container();
            //                   }),
            //                 ],
            //               ),
            //               Text(
            //                 "View the top-ranking individuals from across India, ranked by their performance achievements.",
            //                 style: TextStyleWrapper.textStyle400(color: ColorWrapper.greyColorLight, fontSize: 15),
            //               ),
            //             ],
            //           ),
            //           const Gap(16),
            //           Row(
            //             children: [
            //               //TextButton.icon(onPressed: (){}, label: label)
            //               BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
            //                 builder: (context, state) {
            //                   print("Build method Calls");
            //                   return FilterButtonWidget(
            //                     onTap: state.status!.isLoading
            //                         ? null
            //                         : () {
            //                             context
            //                                 .read<LeaderBoardBloc>()
            //                                 .add(FlatIconButtonStatusEvent(isFlatIcon: true));
            //                             showDialog(
            //                               context: buildContext,
            //                               barrierDismissible: false,
            //                               builder: (context) {
            //                                 print("Builder  Build method Calls");
            //                                 return AlertDialog(
            //                                   contentPadding: EdgeInsets.zero,
            //                                   backgroundColor: ColorWrapper.whiteColor,
            //                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            //                                   content: MultiBlocProvider(
            //                                     providers: [
            //                                       BlocProvider.value(
            //                                         value: leaderBoardBloc,
            //                                       ),
            //                                     ],
            //                                     child: LeaderBoardFilterWidget(),
            //                                   ),
            //                                 );
            //                               },
            //                             );
            //                           },
            //                     filterCount: state.applyFilterCount,
            //                   );
            //                 },
            //               ),
            //               const Gap(12),
            //
            //               BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
            //                 debugPrint("monthList state ${state.searchItemStatus}");
            //                 if (state.searchItemStatus!.isLoading) {
            //                   return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
            //                 }
            //
            //                 if (state.searchItemStatus!.isError) {
            //                   return SizedBox(height: 40, child: Center(child: Text(state.errorMsg ?? "")));
            //                 }
            //
            //                 if (state.searchItemStatus!.isSuccess) {
            //                   // monthYearController.text = state.searchItem ?? "";
            //                   return AutocompleteTextFieldWrapper(
            //                     items: state.searchItemEntity!.searchItemDataList.map((e) {
            //                       return DropdownModel(title: e.fullName ?? "", value: e.fullName ?? "");
            //                     }).toList(),
            //                     onFieldSubmitted: (String value) {
            //                       //  if (value.isNotEmpty) {
            //                       context.read<LeaderBoardBloc>().add(SearchedItemEvent(searchItem: value));
            //                       //}
            //                       context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent(searchParameter: value));
            //                       context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
            //                     },
            //                     onChanged: (e) {
            //                       monthYearController.text = e.value;
            //
            //                       if (e.value.isNotEmpty) {
            //                         context.read<LeaderBoardBloc>().add(SearchedItemEvent(searchItem: e.value));
            //                       }
            //                       context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent(searchParameter: e.value));
            //                       context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
            //                     },
            //                     controller: monthYearController,
            //                     hintText: "Search",
            //                   );
            //                 }
            //
            //                 return Container();
            //               }),
            //               const Spacer(),
            //               BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
            //                   bloc: leaderBoardBloc,
            //                   builder: (context, state) {
            //                      //print("monthListStatus ${state.monthListStatus}");
            //                     if (state.monthListStatus!.isLoading) {
            //                       return const SizedBox(
            //                           height: 30, width: 30, child: Center(child: SmallCircularLoader()));
            //                     }
            //
            //                     if (state.monthListStatus!.isError) {
            //                       return SizedBox(height: 40, child: Center(child: Text(state.errorMsg ?? "")));
            //                     }
            //
            //                     if (state.monthListStatus!.isSuccess) {
            //                       //print("state.selectedMonth ${state.selectedMonth}");
            //                       return CustomDropdown(
            //                           borderColor: ColorWrapper.brandControlBackgroundColor,
            //                           leadingIcon: Padding(
            //                             padding: const EdgeInsets.only(right: 10.0),
            //                             child: SvgPicture.asset("assets/images/calender_icon.svg"),
            //                           ),
            //                           trailingIcon: Padding(
            //                               padding: const EdgeInsets.only(left: 10.0),
            //                               child: SvgPicture.asset("assets/images/dropdown_icon.svg")),
            //                           selectedItem: state.selectedMonth,
            //                           items: state.monthListEntity!.monthModelList.map((e) {
            //                             return e.displayMonth;
            //                           }).toList(),
            //                           onChanged: (e) {
            //                             if(state.selectedMonth != e){
            //                               monthYearController.clear();
            //                             }
            //                             context.read<LeaderBoardBloc>().add(MonthChangeEvent(selectedMonth: e));
            //                             context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent());
            //                             context.read<LeaderBoardBloc>().add(SearchItemEvent());
            //                             context
            //                                 .read<LeaderBoardBloc>()
            //                                 .add(FlatIconButtonStatusEvent(isFlatIcon: true));
            //                           },
            //                           width: 144);
            //                     }
            //
            //                     return Container();
            //                   }),
            //               const Gap(10),
            //               BlocConsumer<LeaderBoardBloc, LeaderBoardState>(listener: (context, state) {
            //                 //context.read<LeaderBoardBloc>().add(RoleChangeEvent(slidingIndex: value));
            //               }, builder: (context, state) {
            //                 return SizedBox(
            //                   width: 360,
            //                   height: 40,
            //                   child: CupertinoSlidingSegmentedControl<int>(
            //                     padding: EdgeInsets.zero,
            //                     backgroundColor: ColorWrapper.whiteColor,
            //                     thumbColor: ColorWrapper.onLayerInteractive,
            //                     //proportionalWidth: true,
            //                     children: {
            //                       0: customTabWidget(title: "CE", selectedIndex: 0, sliding: state.slidingIndex),
            //                       1: customTabWidget(title: "CM", selectedIndex: 1, sliding: state.slidingIndex),
            //                       2: customTabWidget(title: "SCM", selectedIndex: 2, sliding: state.slidingIndex),
            //                       3: customTabWidget(title: "ZH", selectedIndex: 3, sliding: state.slidingIndex),
            //                     },
            //                     groupValue: state.slidingIndex,
            //                     onValueChanged: (int? value) {
            //                       if (state.slidingIndex != value) {
            //                         monthYearController.clear();
            //                       }
            //                       context.read<LeaderBoardBloc>().add(ClearFilterEvent());
            //                       context.read<LeaderBoardBloc>().add(RoleChangeEvent(slidingIndex: value));
            //                       context.read<LeaderBoardBloc>().add(LeaderBoardDataEvent());
            //                       context.read<LeaderBoardBloc>().add(SearchItemEvent());
            //                       context
            //                           .read<LeaderBoardBloc>()
            //                           .add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
            //                       context.read<LeaderBoardBloc>().add(FlatIconButtonStatusEvent(isFlatIcon: true));
            //                     },
            //                   ),
            //                 );
            //               }),
            //             ],
            //           ),
            //           const Gap(10),
            //           Text(
            //             "*The reward includes an incentive along with a three-month consistency bonus.",
            //             style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.chartIndigo),
            //           ),
            //           //  if(monthYearController.text.isNotEmpty)
            //           BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
            //               bloc: leaderBoardBloc,
            //               builder: (context, state) {
            //                 // print("state.selectedMonth ${state.selectedMonth}");
            //                 if (monthYearController.text.isNotEmpty) {
            //                   if (state.leaderBoardDataStatus!.isLoading) {
            //                     return const SizedBox(
            //                         height: 30, width: 30, child: Center(child: SmallCircularLoader()));
            //                   }
            //                   //
            //                   if (state.leaderBoardDataStatus!.isError) {
            //                     return SizedBox(height: 40, child: Center(child: Text(state.errorMsg ?? "")));
            //                   }
            //
            //                   if (state.leaderBoardDataStatus!.isSuccess || state.recordStatus!.isSuccess) {
            //                     int? data = state.leaderBoardEntity?.leaderBoardDataList
            //                             ?.fold(0, (sum, item) => sum! + (item.children?.length ?? 0)) ??
            //                         0;
            //                     return resultsCountWidget(personCount: data ?? 0);
            //                   }
            //                 }
            //
            //                 return const SizedBox.shrink();
            //               }),
            //           const Gap(10),
            //           const CustomTableWidget()
            //         ],
            //       ),
            //     ),
            //   );
            // }

            ));
  }

  Widget customTabWidget({required String title, required int? selectedIndex, required int? sliding}) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyleWrapper.textStyle400(
          fontSize: 16,
          color: selectedIndex == sliding ? ColorWrapper.whiteColor : ColorWrapper.onLayerTertiary,
        ),
      ),
    );
  }

  Widget resultsCountWidget({required int personCount}) {
    return Text(
      "$personCount Result",
      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
    );
  }
}
