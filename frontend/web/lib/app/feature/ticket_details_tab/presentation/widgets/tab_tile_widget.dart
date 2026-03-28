import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Utils/Constants/size.dart';

class TabTileWidget extends StatelessWidget {
  String headerText;
  String footerText;
  bool isSelected;
  TabTileWidget(
      {super.key,
      required this.headerText,
      required this.footerText,
      required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 120,
        height: 64,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.only(left: 8, top: 8, bottom: 8),
        alignment: Alignment.centerLeft,
        decoration: isSelected
            ? BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0XFFFF0026),
                    Color(0XFF9C0017)
                  ], // Using red and dark red
                ),
                borderRadius: BorderRadius.circular(6),
              )
            : BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    Colors.white70
                  ], // Using red and dark red
                ),
                borderRadius: BorderRadius.circular(6),
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              ///ticketData?.ticketCategoryCount.total
              headerText,
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: AppSize.fw800,
                  letterSpacing: -0.4,
                  color:
                      isSelected ? Colors.white : ColorWrapper.onLayerPrimary,
                ),
              ),
            ),
            Text(
              footerText,
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: 12,
                  letterSpacing: -0.4,
                  fontWeight: AppSize.fw400,
                  color: isSelected ? Colors.white : ColorWrapper.greyColor,
                ),
              ),
            ),
          ],
        ));
  }
}
