import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/circular_gradient_loader.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_atm.dart';

import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_on_leave_ce.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../../Common_Widgets/app_svg_wrapper.dart';
import '../../../../../commons/images/images.dart';

class OnLeaveCECardWidget extends StatelessWidget {
  final TemporaryAutoMappingOnLeaveCE ce;
  final double? width;

  const OnLeaveCECardWidget({super.key, required this.ce, this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 70.w,
      // height: 112, // Fixed height
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12), // Reduced padding for fixed height
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Section - CE Details
          Flexible(
            flex: 3,
            child: _buildCEDetailsSection(),
          ),

          // First Divider
          _buildDivider(),

          // Middle Section - Re-assign Mode
          Flexible(
            flex: 1,
            child: _buildReassignSection(context),
          ),

          // Second Divider
          _buildDivider(),

          // Right Section - ATM Progress
          Flexible(
            flex: 1,
            child: _buildProgressSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildCEDetailsSection() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // CE Name and Avatar Row
        Row(
          children: [
            CircleAvatar(
              radius: 14, // Reduced size
              backgroundColor: Colors.grey.shade300,
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: ce.profilePic ?? '',
                  width: 28,
                  height: 28,
                  placeholder: (context, url) => const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  errorWidget: (context, url, error) => Center(
                    child: Text(
                      ce.fullName.isNotEmpty ? ce.fullName[0].toUpperCase() : '?',
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 13,
                        color: ColorWrapper.onLayerPrimary,
                      ),
                    ),
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                ce.fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyleWrapper.textStyle600(
                  fontSize: 15,
                  color: ColorWrapper.onLayerPrimary,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        // Employee ID Row
        Row(
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  "assets/images/identification_card.svg",
                  width: 20,
                  height: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  ce.userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 15,
                    color: ColorWrapper.onLayerPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 6),
            _buildCompactDateRangeBadge(),
          ],
        ),

        const SizedBox(height: 6),

        // Address Row
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/images/map_icon.svg",
              width: 16,
              height: 16,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                ce.address,
                maxLines: 1, // Single line for compact layout
                overflow: TextOverflow.ellipsis,
                style: TextStyleWrapper.textStyle400(
                  fontSize: 14,
                  color: ColorWrapper.onLayerPrimary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompactDateRangeBadge() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE5E9FF),
        borderRadius: BorderRadius.circular(3),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Text(
        "Date Range: ${ce.startRange} - ${ce.endRange}",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyleWrapper.textStyle600(
          fontSize: 14,
          color: const Color(0xFF004596),
        ),
      ),
    );
  }

  Widget _buildReassignSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Re-assign Mode:',
          style: TextStyleWrapper.textStyle400(
            fontSize: 15,
            color: ColorWrapper.onLayerTertiary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Auto Assign',
          style: TextStyleWrapper.textStyle600(fontSize: 15),
        ),
        const SizedBox(height: 8),
        _buildCompactModifyButton(context),
      ],
    );
  }

  Widget _buildCompactModifyButton(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
          onTap: () {
            context.router.back();
          },
          borderRadius: BorderRadius.circular(6),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: ColorWrapper.borderDefault)),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppSvgWrapper(
                  Images.pencilSimpleIcon,
                  height: 16,
                  width: 16,
                ),
                const Gap(8),
                Text(
                  "Modify",
                  style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                ),
              ],
            ),
          )),
    );
  }

  Widget _buildProgressSection() {
    return BlocSelector<TemporaryAutoMappingBloc, TemporaryAutoMappingState, TemporaryAutoMappingOnLeaveCE?>(
      selector: (state) {
        return state.onLeaveCE;
      },
      builder: (context, ce) {
        if (ce == null) return const SizedBox.shrink();
        final int total = ce.totalAtms;
        final int selected = ce.mappedAtm;
        final double percentage = total > 0 ? selected / total : 0.0;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ATM Selection Details
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "ATMs Selected",
                  textAlign: TextAlign.center,
                  style: TextStyleWrapper.textStyle400(
                    fontSize: 15,
                    color: ColorWrapper.onLayerTertiary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "$selected of $total",
                  textAlign: TextAlign.center,
                  style: TextStyleWrapper.textStyle600(fontSize: 15),
                ),
              ],
            ),

            const Gap(16),

            // Stack(
            //   alignment: Alignment.center,
            //   children: [
            CircularGradientLoader(percentage: percentage)
            // CircularPercentIndicator(
            //   radius: 24.0,
            //   lineWidth: 6.0,
            //   percent: percentage.clamp(0.0, 1.0),
            //   center: Text("${(percentage * 100).floor()}%"),
            //   progressColor: Colors.red,
            //   backgroundColor: Colors.grey.shade300,
            //   circularStrokeCap: CircularStrokeCap.round,
            // ),
            //     SizedBox(
            //       width: 40,
            //       height: 40,
            //       child: CircularProgressIndicator(
            //         strokeWidth: 4, // Reduced stroke width
            //         value: percentage.clamp(0.0, 1.0),
            //         backgroundColor: const Color(0xFFD9D9D9),
            //         valueColor: const AlwaysStoppedAnimation<Color>(
            //           ColorWrapper.onLayerInteractive,
            //         ),
            //       ),
            //     ),
            //     Text(
            //       "${(percentage * 100).floor()}%",
            //       style: TextStyleWrapper.textStyle600(
            //         fontSize: 15,
            //         color: ColorWrapper.onLayerPrimary,
            //       ),
            //     ),
            //   ],
            // ),
          ],
        );
      },
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      width: 1,
      height: 85,
      color: ColorWrapper.borderDefault,
    );
  }
}
