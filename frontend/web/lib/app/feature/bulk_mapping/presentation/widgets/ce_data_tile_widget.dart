import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/avatar_wrapper/avtar_wrapper.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/circular_gradient_loader.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/app_svg_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/card_wrapper.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/bloc/bulk_mapping_bloc.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/widgets/date_range_viewer_widget.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/images/images.dart';

class CeDataTileWidget extends StatelessWidget {
  const CeDataTileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCardWrapper(children: [
      BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
        customStatusExtractor: (state) => state.exitedCeDetailsStatus,
        onSuccess: (context, state) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    spacing: 8,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AvatarWrapper().imageAvatar(radius: 16, imagePath: state.exitedCeDetailsModel!.address),
                          const Gap(8),
                          Expanded(
                            child: Text(
                              state.exitedCeDetailsModel!.fullName.nullOrEmptyToNA,
                              style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const AppSvgWrapper(
                            Images.idCardIcon,
                            height: 20,
                            width: 20,
                          ),
                          const Gap(8),
                          Text(
                            state.exitedCeDetailsModel!.userName.nullOrEmptyToNA,
                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                          ),
                          const Gap(16),
                          // text: "${state.exitedCeDetailsModel!.startRange} -  ${state.exitedCeDetailsModel!.endRange}",

                          DateRangeViewerWidget(
                            startDate: state.exitedCeDetailsModel!.startRange.nullOrEmptyToNA,
                            endDate: state.exitedCeDetailsModel!.endRange.nullOrEmptyToNA,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          AppSvgWrapper(
                            Images.mapPinIcon,
                            height: 16,
                            width: 16,
                          ),
                          Gap(4),
                          Expanded(
                            child: Text(
                              state.exitedCeDetailsModel!.address.nullOrEmptyToNA,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                const VerticalDivider(
                  color: ColorWrapper.borderDefault,
                  thickness: 1,
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Re-assign Mode:",
                        style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                      ),
                      Gap(4),
                      Text(
                        "Bulk Mapping",
                        style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                      ),
                      Gap(10),
                      Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: ColorWrapper.borderDefault)),
                        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppSvgWrapper(
                              Images.pencilSimpleIcon,
                              height: 16,
                              width: 16,
                            ),
                            Gap(8),
                            Text(
                              "Modify",
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const VerticalDivider(
                  color: ColorWrapper.borderDefault,
                  thickness: 1,
                ),
                Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ATMs Selected",
                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                        ),
                        const Gap(4),
                        BlocBuilder<BulkMappingBloc, BulkMappingState>(
                          buildWhen: (previous, current) => previous.filteredUnMappedAtmList != current.filteredUnMappedAtmList,
                          builder: (context, state) {
                            return Text(
                              "${state.totalMappedAtmCount} of ${state.exitedCeDetailsModel!.totalAtms}",
                              style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                            );
                          },
                        ),
                      ],
                    )),
                BlocBuilder<BulkMappingBloc, BulkMappingState>(
                  buildWhen: (previous, current) => previous.filteredUnMappedAtmList != current.filteredUnMappedAtmList,
                  builder: (context, state) {
                    return CircularGradientLoader(percentage: state.totalAtmCountPercent);
                  },
                ),
              ],
            ),
          );
        },
      )
    ]);
  }
}
