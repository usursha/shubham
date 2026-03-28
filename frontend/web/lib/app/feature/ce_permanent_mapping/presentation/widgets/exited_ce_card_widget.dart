import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class ExitedCeCardWidget extends StatelessWidget {
  final CePermanentMappingBloc cePermanentMappingBloc;
  final CePermanentMappingExitedCeListResponseModel model;
  final double? width;
  final bool isNavigateDisable;
  const ExitedCeCardWidget({super.key, required this.model, required this.cePermanentMappingBloc, this.width, this.isNavigateDisable = false});

  @override
  Widget build(BuildContext context) {
    print('EXITED CE DETAILS ::: ${model.mappedAtmPercentage}');
    return Container(
      width: width ?? 70.w,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 40.w,
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.grey.shade300,
                      child: CachedNetworkImage(
                        imageUrl: model.ceProfile,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(), // loader while fetching
                        ),
                        errorWidget: (context, url, error) =>
                            Text(model.ceFullName[0], style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary)),
                        fit: BoxFit.cover,
                      ),
                    ),
                    const Gap(8),
                    Text(
                      model.ceFullName,
                      maxLines: 2,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    )
                  ],
                ),
                const Gap(8),
                Row(
                  children: [
                    SvgPicture.asset("assets/images/identification_card.svg"),
                    const Gap(8),
                    Text(
                      model.employeeId,
                      maxLines: 1,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    const Gap(16),
                    Container(
                      decoration: BoxDecoration(
                        color: model.exitedDate.isNotEmpty &&
                                DateFormat("dd MMM yyyy").parse(model.exitedDate).isAfter(DateTime.now().add(const Duration(days: -1)))
                            ? ColorWrapper.layerWarning
                            : ColorWrapper.layerInfo,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      child: Row(
                        children: [
                          Text(
                            model.exitedDate.isEmpty
                                ? ""
                                : DateFormat("dd MMM yyyy").parse(model.exitedDate).isAfter(DateTime.now().add(const Duration(days: -1)))
                                    ? "Exiting Date:"
                                    : "Exited Date:",
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle400(fontSize: 12, color: ColorWrapper.onLayerPrimary),
                          ),
                          const Gap(4),
                          Text(
                            model.exitedDate,
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerDanger),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const Gap(8),
                Row(
                  children: [
                    SvgPicture.asset("assets/images/map_icon.svg"),
                    const Gap(8),
                    Flexible(
                      child: Text(
                        model.address,
                        maxLines: 2,
                        style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            width: 1,
            color: ColorWrapper.borderDefault,
            height: 100,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 56,
                          height: 56,
                          child: CircularProgressIndicator(
                            strokeWidth: 6,
                            semanticsValue: "${model.mappedAtmPercentage}%",
                            // semanticsLabel: "${model.mappedAtmPercentage}%",
                            value: double.parse(model.mappedAtmPercentage.toEmptyPercentage) / 100,
                            backgroundColor: const Color(0xFFD9D9D9),
                            color: ColorWrapper.onLayerInteractive,
                          ),
                        ),
                        Text(
                          "${model.mappedAtmPercentage}%",
                          maxLines: 1,
                          style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ATMs Mapped",
                          maxLines: 1,
                          style: TextStyleWrapper.textStyle400(fontSize: 16, color: ColorWrapper.onLayerTertiary),
                        ),
                        const Gap(4),
                        Text(
                          "${model.mappedAtm} of ${model.assignedAtm}",
                          maxLines: 1,
                          style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerTertiary),
                        )
                      ],
                    )
                  ],
                ),
                const Gap(16),
                if (!isNavigateDisable) SvgPicture.asset("assets/images/arrow_outline_right.svg")
              ],
            ),
          )
        ],
      ),
    );
  }
}
