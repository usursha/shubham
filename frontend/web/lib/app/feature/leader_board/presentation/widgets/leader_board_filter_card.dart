import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_data_state.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_event.dart';

class LeaderBoardFilterCardWidget extends StatelessWidget {
  final List<({String label, Widget widget})> widgets;
  final int selectedFilterTab;
  final Function(int value) onFilterTap;
  final GestureTapCallback onSelectTap;
  final GestureTapCallback onClearTap;
  final bool isSelectDisabled;

  const LeaderBoardFilterCardWidget({
    super.key,
    required this.selectedFilterTab,
    required this.onFilterTap,
    required this.widgets,
    required this.onSelectTap,
    required this.onClearTap,
    required this.isSelectDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: 632, maxWidth: 632, minHeight: 72.h, maxHeight: 72.h),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 20,
              bottom: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Filters",
                  style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.read<LeaderBoardBloc>().add(CancelFilterEvent());
                  },
                  padding: const EdgeInsets.all(2),
                  icon: const Icon(
                    Icons.close,
                    size: 18,
                    color: ColorWrapper.onLayerTertiary,
                  ),
                )
              ],
            ),
          ),
          const Divider(
            color: ColorWrapper.borderDefault,
            height: 1,
          ),
          const Gap(16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180, maxHeight: 420),
                    child: Card(
                        clipBehavior: Clip.antiAlias,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        child: ListView.separated(
                          separatorBuilder: (context, index) => const Divider(
                            height: 0,
                            color: ColorWrapper.borderDefault,
                          ),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widgets.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              onTap: () {
                                onFilterTap.call(index);
                              },
                              tileColor: ColorWrapper.tableRowEven,
                              selectedTileColor: ColorWrapper.unSelectedBottomTabColor,
                              selected: selectedFilterTab == index,
                              textColor: ColorWrapper.greyColor,
                              selectedColor: ColorWrapper.onLayerPrimary,
                              titleTextStyle: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                              title: Text(
                                widgets[index].label,
                              ),
                              trailing: BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
                                return Padding(
                                  padding: EdgeInsets.zero,
                                  child: Text(
                                    filterTextWidget(index: index, state: state),
                                    style: TextStyleWrapper.textStyle600(
                                        color: selectedFilterTab == index
                                            ? ColorWrapper.controlTextColor
                                            : ColorWrapper.unSelectedControlColor,
                                        fontSize: 14),
                                  ),
                                );
                              }),
                            );
                          },
                        )),
                  ),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: widgets[selectedFilterTab].widget),
                        BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
                          if ((state.isStateSearchError ?? false) &&
                              state.stateStatus!.isSuccess &&
                              selectedFilterTab == 3) {
                            return Container(
                              width: 100.w,
                              margin: const EdgeInsets.only(bottom: 8, left: 16, right: 16),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                              decoration: const BoxDecoration(
                                  color: Color(0xFFFEF2F2), borderRadius: BorderRadius.all(Radius.circular(4))),
                              child: Text(
                                "If the result is not visible, please check your selected Zone.",
                                maxLines: 5,
                                style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerDanger, fontSize: 16),
                              ),
                            );
                          }
                          if ((state.isCitySearchError ?? false) &&
                              state.cityStatus!.isSuccess &&
                              selectedFilterTab == 4) {
                            debugPrint("sachin 1212");
                            return Container(
                              width: 100.w,
                              margin: EdgeInsets.only(bottom: 8, left: 16, right: 16),
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                              decoration: BoxDecoration(
                                  color: Color(0xFFFEF2F2), borderRadius: BorderRadius.all(Radius.circular(4))),
                              child: Text(
                                "If the result is not visible, please check your selected Zone & State.",
                                maxLines: 5,
                                style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerDanger, fontSize: 16),
                              ),
                            );
                          }
                          return const SizedBox();
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Column(
              children: [
                const Divider(
                  color: ColorWrapper.borderDefault,
                  height: 1,
                ),
                const Gap(12),
                Row(
                  children: [
                    BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
                      if (state.status!.isLoading) {
                        const SizedBox.shrink();
                      }
                      if (state.filterCount == 0) {
                        return const SizedBox.shrink();
                      }
                      return Container(
                          margin: const EdgeInsets.symmetric(vertical: 7),
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          constraints: const BoxConstraints(minWidth: 180),
                          decoration:
                              BoxDecoration(color: ColorWrapper.blueBGColor, borderRadius: BorderRadius.circular(4)),
                          child: Text(
                            "${state.filterCount} Filter Applied",
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.blueTextColor),
                          ));
                    }),
                    const Spacer(),
                    OutlineButtonWrapper(
                      text: "Clear",
                      onTap: onClearTap,
                    ),
                    const Gap(16),
                    InkWell(
                      child: ButtonWrapper(
                        text: "Apply",
                        isDisable: isSelectDisabled,
                        onTap: onSelectTap,
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  String filterTextWidget({required int index, required LeaderBoardState state}) {
    if (index == 2)
      return (state.selectedZoneFilter == null || state.selectedZoneFilter!.isEmpty)
          ? ""
          : state.selectedZoneFilter!.length.toString();
    if (index == 3)
      return (state.selectedStateFilter == null || state.selectedStateFilter!.isEmpty)
          ? ""
          : state.selectedStateFilter!.length.toString();
    if (index == 4)
      return (state.selectedCityFilter == null || state.selectedCityFilter!.isEmpty)
          ? ""
          : state.selectedCityFilter!.length.toString();
    return "";
  }

  // void onClearTapAction(BuildContext context,LeaderBoardState state,void Function() onClearTap){
  //
  // }
}
