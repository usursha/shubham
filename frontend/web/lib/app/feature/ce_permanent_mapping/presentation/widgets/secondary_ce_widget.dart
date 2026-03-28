import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_data_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_secondary_ce_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_data_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';

class SecondaryCeWidget extends StatelessWidget {
  final CePermanentMappingBloc cePermanentMappingBloc;
  final CePermanentMappingSecondaryCeResponseModel model;
  final double? width;

  const SecondaryCeWidget({super.key, required this.model, required this.cePermanentMappingBloc, this.width});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
      bloc: cePermanentMappingBloc,
      builder: (context, state) {
        if (state.secondaryCeStatus.isSuccess && state.status.isSuccess) {
          bool isSelected = false;
          CePermanentMappingDataEntity? data = state.cePermanentMappingDataEntity!;
          if (data != null) {
            List<CePermanentMappingDataResponseModel> mappedList =
                data.data.where((item) => item.assignedCe == model.ceUserId && item.atmId == state.selectedMappingAtm).toList();
            if (mappedList.isNotEmpty) {
              isSelected = true;
            }
          }
          int assignAtm = data.data.where((item) => item.assignedCe == model.ceUserId).length;
          bool isDisable = model.remainingAtm < 1 ? true : (model.remainingAtm - assignAtm) == 0;
          return InkWell(
            onTap: isDisable
                ? null
                : () {
                    cePermanentMappingBloc
                        .add(CePermanentMappingAssignCeToATMEvent(userId: model.ceUserId, disc: model.atmDistance, mappedCeId: model.ceId));
                  },
            child: Container(
              width: width ?? 30.w,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: isDisable ? ColorWrapper.disableBackgroundColor : Colors.white,
                  border: Border.all(color: isSelected ? ColorWrapper.hitachiRed : Colors.transparent)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: Colors.grey.shade300,
                                  child: CachedNetworkImage(
                                    imageUrl: model.ceProfile,
                                    placeholder: (context, url) => const Center(
                                      child: CircularProgressIndicator(), // loader while fetching
                                    ),
                                    errorWidget: (context, url, error) => Text(model.ceFullName[0],
                                        style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary)),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const Gap(8),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      model.ceFullName,
                                      maxLines: 2,
                                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                    ),
                                    const Gap(4),
                                    Row(
                                      children: [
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
                                          ],
                                        ),
                                        Container(
                                          margin: const EdgeInsets.symmetric(horizontal: 8),
                                          width: 1,
                                          color: ColorWrapper.borderDefault,
                                          height: 20,
                                        ),
                                        Row(
                                          children: [
                                            SvgPicture.asset("assets/images/map_pin_area.svg"),
                                            const Gap(8),
                                            Text(
                                              model.city,
                                              maxLines: 1,
                                              style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(16),
                                          ],
                                        ),
                                      ],
                                    )
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Gap(16),
                      SvgPicture.asset(isSelected ? "assets/images/radio_selected_icon.svg" : "assets/images/radio_unselected_icon.svg"),
                    ],
                  ),
                  const Gap(8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SvgPicture.asset("assets/images/house_icon.svg"),
                                  const Gap(4),
                                  Flexible(
                                    child: Text(
                                      model.address,
                                      maxLines: 1,
                                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            const Gap(16),
                            Container(
                              decoration: BoxDecoration(
                                  color: isDisable ? const Color(0xFFC5D3DA) : const Color(0xFFE6F7FF), borderRadius: BorderRadius.circular(4)),
                              padding: const EdgeInsets.all(4),
                              child: Row(
                                children: [
                                  SvgPicture.asset("assets/images/distance_path_icon.svg"),
                                  const Gap(4),
                                  SizedBox(
                                    width: 54,
                                    child: Text(
                                      model.atmDistance.isEmpty ? "" : double.parse(double.parse(model.atmDistance).toStringAsFixed(1)).toString(),
                                      maxLines: 1,
                                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                    ),
                                  ),
                                  Text(
                                    "km",
                                    maxLines: 1,
                                    style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),
                  Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 72,
                            child: Text(
                              "Assigned",
                              maxLines: 1,
                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          Text(
                            " : ",
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                          ),
                          Text(
                            model.assignedAtm.toString(),
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 72,
                            child: Text(
                              "Remaining",
                              maxLines: 1,
                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          Text(
                            " : ",
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                          ),
                          Text(
                            (model.remainingAtm - assignAtm).toString(),
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 72,
                            child: Text(
                              "Mapped",
                              maxLines: 1,
                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          Text(
                            " : ",
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                          ),
                          Text(
                            (model.mappedAtm + assignAtm).toString(),
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                          )
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        }
        return const Gap(0);
      },
    );
  }
}
