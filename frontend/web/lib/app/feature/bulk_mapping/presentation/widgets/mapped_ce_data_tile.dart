import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/avatar_wrapper/avtar_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/app_svg_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/title_value_wrapper.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/commons/extensions/int_extension.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/images/images.dart';

class MappedCeDataTile extends StatelessWidget {
  final BulkCeUserDetailsModel value;
  final BulkCeUserDetailsModel? groupValue;
  final dynamic Function(dynamic) onTap;
  final BulkCeUserDetailsModel userDetails;
  const MappedCeDataTile({super.key, required this.value, required this.groupValue, required this.onTap, required this.userDetails});

  bool get isSelected => value == groupValue;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
          color: isSelected ? ColorWrapper.onLayerInverse : ColorWrapper.layerLevel0,
          border: Border(right: BorderSide(color: isSelected ? ColorWrapper.onLayerInverse : ColorWrapper.borderDefault))),
      child: Column(
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AvatarWrapper().imageAvatar(imagePath: userDetails.profilePic, radius: isSelected ? 22 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      userDetails.fullName.nullOrEmptyToNA,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    if (isSelected)
                      IntrinsicHeight(
                        child: Row(
                          children: [
                            AppSvgWrapper(Images.idCardIcon),
                            Gap(4),
                            ConstrainedBox(
                              constraints: BoxConstraints(minWidth: 33),
                              child: Text(
                                userDetails.userId.toNaIfEmptyOrNull,
                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                              ),
                            ),
                            Gap(8),
                            Divider(
                              color: ColorWrapper.borderDefault,
                              thickness: 10,
                            ),
                            const Gap(8),
                            const AppSvgWrapper(Images.mapPinAreaIcon),
                            const Gap(4),
                            ConstrainedBox(
                              constraints: BoxConstraints(minWidth: 33),
                              child: Text(
                                userDetails.city.nullOrEmptyToNA,
                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              RadioButtonWrapper(
                value: value,
                groupValue: groupValue,
                onTap: onTap,
              )
            ],
          ),
          if (isSelected)
            Row(
              children: [
                AppSvgWrapper(Images.houseIcon),
                Gap(4),
                Expanded(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: 33),
                    child: Text(
                      userDetails.address.nullOrEmptyToNA,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                    ),
                  ),
                ),
              ],
            ),
          Row(
            spacing: 10,
            children: [
              AppTitleValueWrapper.list(
                "Assigned",
                userDetails.assignedAtms.toNaIfEmptyOrNull,
              ),
              AppTitleValueWrapper.list(
                "Remaining",
                userDetails.remaining.toNaIfEmptyOrNull,
              ),
              ValueListenableBuilder(
                  valueListenable: userDetails.atmList!,
                  builder: (context, value, child) {
                    return AppTitleValueWrapper.list(
                      "Mapped",
                      userDetails.mapped.toNaIfEmptyOrNull,
                    );
                  }),
            ],
          ),
        ],
      ),
    );
  }
}
