import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/chip_wrapper/chip_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/app_svg_wrapper.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/atm_details_gallery_details_dialog.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';
import 'package:ops360/commons/images/images.dart';

var atmIdWithImages = "APCN03620";

class GalleryTabScreen extends StatelessWidget {
  final String atmId;
  final AtmDetailsBloc atmDetailsBloc;

  const GalleryTabScreen({super.key, required this.atmId, required this.atmDetailsBloc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.galleryImageListStatus,
      onSuccess: (context, state) {
        if (state.searchImageModelList.isEmpty) {
          return const NoResultsWidget();
        }
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 308 / 220),
          itemCount: state.searchImageModelList.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return GalleryCardWidget(
              atmDetailsBloc: atmDetailsBloc,
              imageModel: state.searchImageModelList[index],
              atmId: atmId,
            );
          },
        );
      },
    );
  }
}

class GalleryCardWidget extends StatelessWidget {
  final ADGImageListModel imageModel;
  final String atmId;
  final AtmDetailsBloc atmDetailsBloc;

  const GalleryCardWidget({super.key, required this.imageModel, required this.atmId, required this.atmDetailsBloc});

  ChipStatus get getTicketTypeColor {
    if (imageModel.isTicketStatusClosed) return ChipStatus.disabled;
    switch (imageModel.ticketType.toLowerCase()) {
      case "down":
        return ChipStatus.danger;
      case "site visit":
        return ChipStatus.info;
      case "adhoc":
        return ChipStatus.normal;
      case "incident":
        return ChipStatus.warning;
      default:
        return ChipStatus.disabled;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        atmDetailsBloc.add(GetADGImageDetailsRemarkDateEvent(atmId: atmId, ticketNumber: imageModel.ticketNumber));

        showDialog(
          context: context,
          builder: (ctx) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              backgroundColor: ColorWrapper.whiteColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              content: BlocProvider.value(
                value: atmDetailsBloc,
                child: AtmDetailsGalleryDetailsDialog(
                    atmDetailsBloc: atmDetailsBloc,
                    atmId: atmId,
                    ticketId: imageModel.ticketNumber,
                    imageListItem: imageModel),
              ),
            );
          },
        );
      },
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: ColorWrapper.onLayerInverse),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Image.network(
                  imageModel.thumbnailImage,
                  // base64Decode(dummyImage),
                  fit: BoxFit.cover,
                  height: 126,
                  width: double.infinity,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black,
                      ],
                    ),
                  ),
                  height: 126,
                  width: double.infinity,
                ),
                Positioned(
                  left: 12,
                  bottom: 8,
                  child: Text(
                    "${imageModel.noOfAttachments} Attachments",
                    style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerInverse),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Row(
                    spacing: 12,
                    children: [
                      AppSvgWrapper(
                        Images.flagFilledIcon,
                        color: imageModel.isFlaggedBool ? ColorWrapper.onLayerDanger : ColorWrapper.layerLevel3,
                      ),
                      Expanded(
                        child: Text(
                          imageModel.ticketNumber,
                          style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                        ),
                      )
                    ],
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      ChipWrapper(
                        text: imageModel.status,
                        status: imageModel.isTicketStatusClosed ? ChipStatus.disabled : ChipStatus.success,
                      ),
                      Gap(8),
                      ChipWrapper(
                        text: imageModel.ticketType,
                        status: getTicketTypeColor,
                      ),
                      const Spacer(),
                      if (imageModel.isTicketStatusClosed == false) ...[
                        const AppSvgWrapper(
                          Images.timerFilledIcon,
                          color: ColorWrapper.onLayerWarning,
                          width: 16,
                          height: 16,
                        ),
                        const Gap(4),
                        Text(
                          '${imageModel.hoursPassed}hrs',
                          style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerWarning),
                        ),
                      ],
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
