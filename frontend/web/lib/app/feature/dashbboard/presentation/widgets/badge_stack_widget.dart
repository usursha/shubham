import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';

class BadgeStack extends StatelessWidget {
  final String svgAsset;
  final String? badgeText;
  final List<double> badgePosition;

  const BadgeStack({
    Key? key,
    required this.svgAsset,
    this.badgeText,
    required this.badgePosition,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SvgPicture.asset(svgAsset),
        if (badgeText != null && int.tryParse(badgeText!) != null && int.parse(badgeText!) > 0)
          Positioned(
            right: badgePosition[0],
            top: badgePosition[1],
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800),
                borderRadius: BorderRadius.circular(2.0),
              ),
              constraints: const BoxConstraints(
                minWidth: 10,
                minHeight: 10,
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  child: Text(
                    badgeText!,
                    style: GoogleFonts.lato(
                      color: AppColor.whiteColor,
                      letterSpacing: -0.4,
                      fontWeight: AppSize.fw600,
                      fontSize: 10.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
