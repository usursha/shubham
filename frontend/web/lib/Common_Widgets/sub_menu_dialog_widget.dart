import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:popover/popover.dart';

class SubMenuDialogWidget extends StatelessWidget {
  final Widget child;
  final ValueNotifier<int> selected;
  final ValueNotifier<int> selectedSub;
  final Function(int) onChanged;
  final Function(int) onChangedSub;
  const SubMenuDialogWidget({
    super.key,
    required this.child,
    required this.selected,
    required this.selectedSub,
    required this.onChanged,
    required this.onChangedSub,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        try {
          var result = await showPopover(
            radius: 8,
            context: context,
            bodyBuilder: (context) => ValueListenableBuilder(
                valueListenable: selected,
                builder: (_, selected, child) {
                  print("Inside selected $selected");
                  return ValueListenableBuilder(
                      valueListenable: selectedSub,
                      builder: (_, selectedSub, child) {
                        print("Inside selectedSub $selectedSub");
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          // shrinkWrap: true,
                          // padding: const EdgeInsets.all(8),
                          children: [
                            AppExpansionMenuItem(
                              index: 15,
                              title: "Rank Details",
                              selected: selected == 15,
                              onChanged: onChanged,
                              children: [
                                AppDialogMenuItem.subMenu(
                                  onChanged: onChangedSub,
                                  index: 16,
                                  title: "Leaderboard",
                                  selected: selectedSub == 16,
                                  selectedTextStyle: TextStyleWrapper.textStyle600(),
                                ),
                                AppDialogMenuItem.subMenu(
                                  index: 17,
                                  title: "Team Leaderboard",
                                  onChanged: onChangedSub,
                                  selected: selectedSub == 17,
                                  selectedTextStyle: TextStyleWrapper.textStyle600(),
                                ),
                                AppDialogMenuItem.subMenu(
                                  index: 18,
                                  title: "My Scoreboard",
                                  onChanged: onChangedSub,
                                  selected: selectedSub == 18,
                                  selectedTextStyle: TextStyleWrapper.textStyle600(),
                                ),
                              ],
                            ),

                            /// will be implemented in future releases
                            // AppDialogMenuItem(
                            //   index: 19,
                            //   title: "Help & FAQ",
                            //   onChanged: onChanged,
                            //   selected: selected == 1,
                            // ),
                            // AppDialogMenuItem(
                            //   index: 20,
                            //   title: "Privacy / T&C",
                            //   onChanged: onChanged,
                            //   selected: selected == 2,
                            // ),
                            // const Gap(8),
                            const Divider(
                              height: 0,
                            ),
                            AppDialogMenuItem(
                              index: 21,
                              title: "Log Out",
                              onChanged: onChanged,
                              selected: selected == 21,
                              textColor: ColorWrapper.buttonsDanger,
                            ),
                          ],
                        );
                      });
                }),
            shadow: [
              BoxShadow(
                color: ColorWrapper.blackColor.withAlpha(50),
                blurRadius: 10,
              )
            ],
            barrierColor: Colors.transparent,
            constraints: const BoxConstraints(maxWidth: 210),
            onPop: () => print('Popover was popped!'),
            direction: PopoverDirection.right,
          );
        } catch (e, st) {
          print("dialog error $e");
          print(st);
        }
      },
      child: child,
    );
  }
}

class SubMenuDialogWidget2 extends StatelessWidget {
  final ValueNotifier<int> selected;
  final ValueNotifier<int> selectedSub;
  final Function(int) onChanged;
  final Function(int) onChangedSub;
  final int selectedMenu;
  final int selectedSubMenu;
  const SubMenuDialogWidget2({
    super.key,
    required this.selected,
    required this.selectedSub,
    required this.onChanged,
    required this.onChangedSub,
    required this.selectedMenu,
    required this.selectedSubMenu,
  });

  @override
  Widget build(BuildContext context) {
    print("Dialog Sub Menu $selected, $selectedSub - $selectedMenu, $selectedSubMenu");
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SvgPicture.asset(
              "assets/images/sidebar_menu_arrow.svg",
            ),
          ),
          Container(
            constraints: const BoxConstraints(maxWidth: 210),
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: ColorWrapper.whiteColor,
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: ValueListenableBuilder(
                valueListenable: selected,
                builder: (_, selected, child) {
                  print("Inside selected $selected");
                  return ValueListenableBuilder(
                      valueListenable: selectedSub,
                      builder: (_, selectedSub, child) {
                        print("Inside selectedSub $selectedSub");

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          // shrinkWrap: true,
                          // padding: const EdgeInsets.all(8),
                          children: [
                            AppExpansionMenuItem(
                              index: 15,
                              title: "Rank Details",
                              selected: selectedMenu == 15,
                              onChanged: onChanged,
                              children: [
                                AppDialogMenuItem.subMenu(
                                  onChanged: onChangedSub,
                                  index: 16,
                                  title: "Leaderboard",
                                  selected: selectedSubMenu == 16,
                                  selectedTextStyle: TextStyleWrapper.textStyle600(),
                                ),
                                AppDialogMenuItem.subMenu(
                                  index: 17,
                                  title: "Team Leaderboard",
                                  onChanged: onChangedSub,
                                  selected: selectedSubMenu == 17,
                                  selectedTextStyle: TextStyleWrapper.textStyle600(),
                                ),
                                AppDialogMenuItem.subMenu(
                                  index: 18,
                                  title: "My Scoreboard",
                                  onChanged: onChangedSub,
                                  selected: selectedSubMenu == 18,
                                  selectedTextStyle: TextStyleWrapper.textStyle600(),
                                ),
                              ],
                            ),

                            /// will be implemented in future releases
                            // AppDialogMenuItem(
                            //   index: 19,
                            //   title: "Help & FAQ",
                            //   onChanged: onChanged,
                            //   selected: selectedMenu == 19,
                            // ),
                            // AppDialogMenuItem(
                            //   index: 20,
                            //   title: "Privacy / T&C",
                            //   onChanged: onChanged,
                            //   selected: selectedMenu == 20,
                            // ),
                            // const Gap(8),
                            const Divider(
                              height: 0,
                            ),
                            AppDialogMenuItem(
                              index: 21,
                              title: "Log Out",
                              onChanged: onChanged,
                              selected: selectedMenu == 21,
                              textColor: ColorWrapper.buttonsDanger,
                            ),
                          ],
                        );
                      });
                }),
          ),
        ],
      ),
    );
  }
}

class AppDialogMenuItem extends StatelessWidget {
  final String title;
  final bool selected;
  final Color tileColor;
  final Color selectedTileColor;
  final Color selectedTextColor;
  final Color textColor;
  final GestureTapCallback? onTap;
  final Widget? trailing;
  final TextStyle? selectedTextStyle;
  final int index;
  final Function(int selected)? onChanged;

  const AppDialogMenuItem({
    super.key,
    required this.title,
    required this.selected,
    this.textColor = ColorWrapper.greyColorLight,
    this.tileColor = ColorWrapper.whiteColor,
    this.selectedTextColor = ColorWrapper.whiteColor,
    this.selectedTileColor = ColorWrapper.selectedTabColor,
    this.onTap,
    this.trailing,
    this.selectedTextStyle,
    required this.index,
    this.onChanged,
  });

  const AppDialogMenuItem.subMenu({
    super.key,
    required this.title,
    required this.selected,
    this.tileColor = ColorWrapper.tableRowEven,
    this.textColor = ColorWrapper.subTitleColor,
    this.selectedTextColor = ColorWrapper.controlTextColor,
    this.selectedTileColor = ColorWrapper.unSelectedBottomTabColor,
    this.onTap,
    this.trailing,
    this.selectedTextStyle,
    required this.index,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        selected: selected,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        dense: true,
        textColor: textColor,
        tileColor: tileColor,
        hoverColor: ColorWrapper.greyColor.withAlpha(30),
        selectedTileColor: selectedTileColor,
        selectedColor: selectedTextColor,
        trailing: trailing,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        titleTextStyle: selected && selectedTextStyle != null ? selectedTextStyle : TextStyleWrapper.textStyle400(),
        onTap: onTap ?? () => onChanged?.call(index),
        style: ListTileStyle.drawer,
        title: Text(title),
      ),
    );
  }
}

class AppExpansionMenuItem extends StatelessWidget {
  final int index;
  final String title;
  final bool selected;
  final Color? tileColor;
  final Color? textColor;
  final Function(int selected) onChanged;
  final List<AppDialogMenuItem> children;

  AppExpansionMenuItem({
    super.key,
    required this.index,
    required this.title,
    required this.selected,
    this.tileColor,
    this.textColor,
    required this.onChanged,
    required this.children,
  });

  ValueNotifier<bool> isExpanded = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    isExpanded.value = selected;
    return ValueListenableBuilder(
        valueListenable: isExpanded,
        builder: (context, expanded, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppDialogMenuItem(
                index: index,
                title: title,
                selected: selected,
                trailing: RotatedBox(
                  quarterTurns: expanded ? 2 : 0,
                  child: SvgPicture.asset(
                    'assets/images/caret_down.svg',
                    colorFilter: ColorFilter.mode(
                        expanded ? ColorWrapper.whiteColor : ColorWrapper.subTitleColor, BlendMode.srcIn),
                  ),
                ),
                onTap: () {
                  isExpanded.value = !isExpanded.value;
                  onChanged.call(isExpanded.value ? index : -1);
                },
              ),
              if (expanded) ...children,
            ],
          );
        });
  }
}
