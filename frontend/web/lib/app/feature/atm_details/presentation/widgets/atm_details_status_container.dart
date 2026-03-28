import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class AtmDetailsStatusContainer extends StatelessWidget {
  final String iconPath;
  final String title;
  final String? value;
  final Color? valueTextColor;
  final void Function()? onTap;
  const AtmDetailsStatusContainer(
      {super.key, required this.iconPath, required this.title, this.value, this.valueTextColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: ColorWrapper.onLayerInverse, borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              height: 24,
              width: 24,
            ),
            const Gap(4),
            Text(
              title,
              style: TextStyleWrapper.textStyle400(
                fontSize: 14,
                color: ColorWrapper.onLayerSecondary,
              ),
            ),
            if (value != null)
              Text(
                value!,
                style: TextStyleWrapper.textStyle400(
                  fontSize: 14,
                  color: valueTextColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
