import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class FilterCardWidget extends StatelessWidget {
  // final List<({String label, Widget widget})> widgets;
  final List<FilterModel> widgets;
  final int selectedFilterTab;
  final Function(int value) onFilterTap;
  final GestureTapCallback onSelectTap;
  final GestureTapCallback onClearTap;
  final bool isSelectDisabled;
  final int filterAppliedCount;
  const FilterCardWidget({
    super.key,
    required this.selectedFilterTab,
    required this.onFilterTap,
    required this.widgets,
    required this.onSelectTap,
    required this.isSelectDisabled,
    required this.onClearTap,
    required this.filterAppliedCount,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 650, maxWidth: 650, maxHeight: 580, minHeight: 580),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: 4,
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
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180),
                    child: Card(
                        clipBehavior: Clip.antiAlias,
                        elevation: 0,
                        margin: EdgeInsets.zero,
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
                            final int? currentCount = widgets[index].count;

                            return ListTile(
                              minTileHeight: 42,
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
                              title: Text(
                                widgets[index].label,
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                              trailing: currentCount == null || currentCount == 0 // Use the correct count
                                  ? null
                                  : Text(
                                      "$currentCount",
                                      style: TextStyleWrapper.textStyle400(
                                          color: ColorWrapper.onLayerSecondary, fontSize: 14),
                                    ),
                            );
                          },
                        )),
                  ),
                  Expanded(child: widgets[selectedFilterTab].widget)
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
                    if (filterAppliedCount > 0)
                      Container(
                          margin: const EdgeInsets.symmetric(vertical: 7),
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          constraints: const BoxConstraints(minWidth: 180),
                          decoration:
                              BoxDecoration(color: ColorWrapper.blueBGColor, borderRadius: BorderRadius.circular(4)),
                          child: Text(
                            "$filterAppliedCount Filter Applied",
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.blueTextColor),
                          )),
                    const Spacer(),
                    OutlineButtonWrapper(
                      text: "Clear",
                      width: 160,
                      splashColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      onTap: onClearTap,
                    ),
                    const Gap(16),
                    InkWell(
                      child: ButtonWrapper(
                        text: "Apply",
                        splashColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        width: 160,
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
}
