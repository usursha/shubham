import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_ce.dart';

class TemporaryAutoMappingCEItem extends StatelessWidget {
  final TemporaryAutoMappingCE ce;
  final double? width;
  const TemporaryAutoMappingCEItem({super.key, required this.ce, this.width});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // cePermanentMappingBloc.add(SelectPrimaryCeEvent(selectedPrimaryCe: model, context: context));
        // context.router.navigate(CePermanentMappingDetailsRoute(userid: model.ceId));
      },
      child: Container(
        width: width ?? 30.w,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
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
                              imageUrl: '',
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              errorWidget: (context, url, error) => Text((ce.ceUserName ?? ' ')[0],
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
                                ce.ceUserName ?? 'N/A',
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
                                        ce.employeeCode,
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
                                        ce.city,
                                        overflow: TextOverflow.ellipsis,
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
              ],
            ),
            const Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset("assets/images/house_icon.svg"),
                const Gap(4),
                Flexible(
                  child: Text(
                    ce.homeAddress,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                  ),
                )
              ],
            ),
            const Gap(8),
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
                      ce.atmCount.toString(),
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
                      ce.remaining.toString(),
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
                      ce.mappedAtm.toString(),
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
}
