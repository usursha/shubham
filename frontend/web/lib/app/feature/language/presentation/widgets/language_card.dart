import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ops360/app/feature/language/domain/entities/language.dart';


class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
    required this.bgColor,
    required this.textColor,
  });
  final Language language;
  final bool isSelected;
  final VoidCallback onTap;
  final Color bgColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 142,
        height: 64,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: const BorderRadius.all(Radius.circular(4)),
          border: isSelected
              ? Border.all(color: ColorWrapper.activeBackgroundColor)
              : null,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    language.translation,
                    style: TextStyleWrapper.textStyle600(
                      fontSize: 14.px,
                      color: textColor,
                    ),
                  ),
                  Text(
                    language.languageName,
                    style: TextStyleWrapper.textStyle400(
                      fontSize: 14.px,
                      color: ColorWrapper.blackColor1,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              SvgPicture.asset('assets/images/checck_circle.svg')
            else
              Container(),
          ],
        ),
      ),
    );
  }
}
