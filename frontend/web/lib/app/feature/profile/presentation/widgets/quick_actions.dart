import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QuickActionsForHelp extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconAsset;
  final VoidCallback onTap;

  const QuickActionsForHelp({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 308.px,
        height: 84.px,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: ColorWrapper.borderDefault),
        ),
        child: Row(
          children: [
            Container(
              width: 54.px,
              height: 54.px,
              decoration: BoxDecoration(
                color: const Color(0xffF4F4F4),
                borderRadius: BorderRadius.circular(6), // cornerRadius6
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconAsset,
                  width: 24,
                  height: 24,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyleWrapper.textStyle600(
                      // SemiBold
                      fontSize: 14,
                      height: 18 / 14, // line-height 18px
                      letterSpacing: -0.08, // -0.08px
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyleWrapper.textStyle400(
                      // Regular
                      fontSize: 14,
                      height: 18 / 14,
                      letterSpacing: -0.08,
                      color: ColorWrapper.greyColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
