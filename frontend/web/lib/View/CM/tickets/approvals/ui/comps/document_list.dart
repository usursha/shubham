// import 'dart:convert';
// import 'dart:nativewrappers/_internal/vm/lib/core_patch.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/colors.dart';

class DocumentList extends StatelessWidget {
  final ticketData;
  DocumentList({super.key, required this.ticketData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: 1,
        separatorBuilder: (context, index) {
          return const SizedBox(width: 8);
        },
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.only(left: 12, right: 12),
            decoration: const BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
                border: Border(
                    right: BorderSide(
                        color: AppColor.greyExtraLightColor,
                        style: BorderStyle.solid,
                        width: 1),
                    left: BorderSide(
                        color: AppColor.greyExtraLightColor,
                        style: BorderStyle.solid,
                        width: 1),
                    bottom: BorderSide(
                        color: AppColor.greyExtraLightColor,
                        style: BorderStyle.solid,
                        width: 1),
                    top: BorderSide(
                        color: AppColor.greyExtraLightColor,
                        style: BorderStyle.solid,
                        width: 1))),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Image(
                  image: Svg('assets/images/doc_pdf.svg'),
                  width: 24,
                  height: 24,
                ),
                const SizedBox(width: 8),
                const SizedBox(width: 8),
                Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('document',
                          style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  color: AppColor.blackColor, fontSize: 15))),
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text('3.4 MB',
                            style: GoogleFonts.lato(
                                textStyle: TextStyle(
                                    color: AppColor.greyLightColor,
                                    fontSize: 14))),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: const Image(
                      image: Svg('assets/images/download.svg'),
                      width: 24,
                      height: 24,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
