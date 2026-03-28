import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/custom_down_button.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/single_value_slider.dart';

import '../app/feature/dashbboard/data/models/mtd_uptime_response.dart';

class MtdUptimeGraphWidget extends StatelessWidget {
  final String lastUpdated;
  final List<String> dropdownItems;
  final String? selectedValue;
  final ValueChanged<String?>? onDropdownChanged;
  final bool showSlider;
  final double sliderValue;
  final double height;
  final double width;
  final List<CmWiseBankList>? mtdUptimeResponse;
  final bool isLoading;
  final double donutRedValue;
  final double donutBlueValue;
  final double donutSize;
  final double donutStrokeWidth;
  final bool isEnabled;

  const MtdUptimeGraphWidget({
    super.key,
    required this.lastUpdated,
    required this.dropdownItems,
    required this.selectedValue,
    required this.onDropdownChanged,
    required this.sliderValue,
    required this.mtdUptimeResponse,
    this.showSlider = false,
    this.isLoading = false,
    this.donutRedValue = 50,
    this.donutBlueValue = 50,
    this.donutSize = 100,
    this.height = 210,
    this.width = 310,
    this.donutStrokeWidth = 20,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isEnabled) {
          showDialog(
            context: context,
            builder: (context) {
              String? localSelectedValue = selectedValue;
              double? localSliderValue = sliderValue;
              return AlertDialog(
                contentPadding: EdgeInsets.zero,
                content: Container(
                  height: 294,
                  width: 524,
                  decoration: BoxDecoration(
                    color: ColorWrapper.whiteColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.only(top: 24, bottom: 16, right: 24, left: 24),
                  child: StatefulBuilder(
                    builder: (context, setState) {
                      return _MtdUptimeContent(
                        isLoading: isLoading,
                        lastUpdated: lastUpdated,
                        dropdownItems: dropdownItems,
                        isCrossIcon: isEnabled,
                        selectedValue: localSelectedValue,
                        onDropdownChanged: (val) {
                          // for(int i=0;i<mtdUptimeEntity.mtdUptimeResponse.)
                          final matched = mtdUptimeResponse?.firstWhere((e) => e.bankName == val);
                          setState(() {
                            localSelectedValue = val;
                            localSliderValue = matched?.mtdUptime ?? 0;
                          });
                        },
                        showSlider: showSlider,
                        sliderValue: localSliderValue ?? 0,
                      );
                    },
                  ),
                ),
              );
            },
          );
        }
      },
      child: Container(
        height: height,
        width: width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          color: ColorWrapper.whiteColor,
        ),
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MtdUptimeContent(
              isLoading: isLoading,
              lastUpdated: lastUpdated,
              dropdownItems: dropdownItems,
              selectedValue: selectedValue,
              onDropdownChanged: onDropdownChanged,
              showSlider: showSlider,
              sliderValue: sliderValue,
            ),
          ],
        ),
      ),
    );
  }
}

class _MtdUptimeContent extends StatelessWidget {
  final String lastUpdated;
  final List<String> dropdownItems;
  final String? selectedValue;
  final bool? isCrossIcon;
  final bool isLoading;
  final ValueChanged<String?>? onDropdownChanged;
  final bool showSlider;
  final double sliderValue;

  const _MtdUptimeContent({
    required this.lastUpdated,
    required this.dropdownItems,
    required this.selectedValue,
    required this.onDropdownChanged,
    this.isCrossIcon = false,
    required this.isLoading,
    required this.showSlider,
    required this.sliderValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "MTD Uptime",
              style: TextStyleWrapper.textStyle600(
                fontSize: isCrossIcon! ? 22 : 16,
                color: ColorWrapper.onLayerPrimary,
              ),
            ),
            if (isCrossIcon!)
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: SvgPicture.asset(
                  'assets/images/cross_icon.svg',
                  height: 15,
                  width: 15,
                ),
              ),
          ],
        ),
        if (isCrossIcon!) const Gap(4),
        isLoading
            ? const SizedBox(
                height: 150,
                child: Center(child: SmallCircularLoader()),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  RichText(
                    text: TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: [
                        TextSpan(
                          text: 'Last Updated at: ',
                          style: TextStyleWrapper.textStyle400(
                            fontSize: isCrossIcon! ? 16 : 14,
                            color: ColorWrapper.toastSubtleSubTextColor,
                          ),
                        ),
                        TextSpan(
                          text: lastUpdated,
                          style: TextStyleWrapper.textStyle400(
                            fontSize: isCrossIcon! ? 16 : 14,
                            color: ColorWrapper.onLayerInteractive,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Bank',
                    style: TextStyleWrapper.textStyle400(
                      fontSize: 14,
                      color: ColorWrapper.onLayerSecondary,
                    ),
                  ),
                  const Gap(4),
                  SizedBox(
                    width: 280,
                    height: 34,
                    child: CommonDropdownButton<String>(
                      items: dropdownItems,
                      selectedValue: selectedValue,
                      iconHeight: 7.5,
                      iconWidth: 13.75,
                      width: isCrossIcon! ? 524 - 32 : 294,
                      onChanged: onDropdownChanged!,
                      hintText: "All Banks",
                    ),
                  ),
                  if (showSlider) Gap(isCrossIcon! ? 48 : 4),
                  //Spacer(),
                  if (showSlider)
                    SingleValueSlider(
                      width: double.infinity,
                      sliderValue: sliderValue,
                    ),
                ],
              )
      ],
    );
  }
}
