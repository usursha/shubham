import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';

class DownloadOptions extends StatelessWidget {
  final bool isLoadingXls;
  final bool isLoadingCsv;
  final VoidCallback onDownloadXls;
  final VoidCallback onDownloadCsv;

  const DownloadOptions({
    super.key,
    required this.isLoadingXls,
    required this.isLoadingCsv,
    required this.onDownloadXls,
    required this.onDownloadCsv,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      width: 195.px,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.px),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildDownloadOption(
            isLoading: isLoadingXls,
            iconPath: "assets/images/xls.svg",
            label: ".XLS",
            onTap: onDownloadXls,
          ),
          const VerticalDivider(
            color: AppColor.greyColor,
            thickness: 2,
          ),
          _buildDownloadOption(
            isLoading: isLoadingCsv,
            iconPath: "assets/images/csv.svg",
            label: ".CSV",
            onTap: onDownloadCsv,
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadOption({
    required bool isLoading,
    required String iconPath,
    required String label,
    required VoidCallback onTap,
  }) {
    return isLoading
        ? const SmallCircularLoader()
        : InkWell(
      onTap: onTap,
      child: Row(
        children: [
          SvgPicture.asset(iconPath),
          Text(
            label,
            style: GoogleFonts.lato(
              letterSpacing: -0.4.px,
              color: AppColor.redColor,
              fontSize: 17.px,
              fontWeight: AppSize.fw600,
            ),
          ),
        ],
      ),
    );
  }
}

class FloatingActionButtonWidget extends StatelessWidget {
  final bool isFloatIcon;
  final VoidCallback onPressed;

  const FloatingActionButtonWidget({
    super.key,
    required this.isFloatIcon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.px,
      width: 48.px,
      child: FloatingActionButton(
        backgroundColor: isFloatIcon ? ColorWrapper.hitachiRed : AppColor.blackColor,
        shape: CircleBorder(
          side: BorderSide(
            color: isFloatIcon ? ColorWrapper.hitachiRed : AppColor.blackColor,
            width: 2,
          ),
        ),
        onPressed: onPressed,
        child: SvgPicture.asset(
          isFloatIcon ? "assets/images/download_icon.svg" : "assets/images/close_icon.svg",
          colorFilter: isFloatIcon ? null : const ColorFilter.mode(AppColor.whiteColor, BlendMode.srcATop),
        ),
      ),
    );
  }
}


