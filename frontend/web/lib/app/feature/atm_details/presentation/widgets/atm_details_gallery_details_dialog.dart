import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/chip_wrapper/chip_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/popover_wrapper/popover_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/app_svg_wrapper.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/title_value_wrapper.dart';
import 'package:ops360/commons/download_file/web_image_downloader.dart';
import 'package:ops360/commons/extensions/color_extensions.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/images/images.dart';
import 'package:sized_context/sized_context.dart';

class AtmDetailsGalleryDetailsDialog extends StatefulWidget {
  final String atmId;
  final String ticketId;
  final AtmDetailsBloc atmDetailsBloc;
  final ADGImageListModel imageListItem;

  const AtmDetailsGalleryDetailsDialog(
      {super.key,
      required this.atmId,
      required this.ticketId,
      required this.atmDetailsBloc,
      required this.imageListItem});

  @override
  State<AtmDetailsGalleryDetailsDialog> createState() => _AtmDetailsGalleryDetailsDialogState();
}

class _AtmDetailsGalleryDetailsDialogState extends State<AtmDetailsGalleryDetailsDialog> {
  var pageController = PageController(viewportFraction: 1, initialPage: 0);
  var currentImage = 0;

  bool isTicketStatusClosed(String status) {
    return status.toLowerCase() == "close";
  }

  ChipStatus getTicketTypeColor(String status, String ticketType) {
    if (isTicketStatusClosed(status)) return ChipStatus.disabled;
    switch (ticketType.toLowerCase()) {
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
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 848, maxWidth: 848, minHeight: 830, maxHeight: 830),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.imageListItem.ticketNumber,
                  style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  padding: const EdgeInsets.all(2),
                  icon: const Icon(
                    Icons.close,
                    size: 18,
                    color: ColorWrapper.onLayerTertiary,
                  ),
                )
              ],
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          ChipWrapper(
                            // text: "Open",
                            text: widget.imageListItem.status,
                            status: isTicketStatusClosed(widget.imageListItem.status)
                                ? ChipStatus.disabled
                                : ChipStatus.success,
                          ),
                          Gap(8),
                          ChipWrapper(
                            // text: "DOWN",
                            text: widget.imageListItem.ticketType,
                            status: getTicketTypeColor(widget.imageListItem.status, widget.imageListItem.ticketType),
                          ),
                          Gap(16),
                          if (widget.imageListItem.hoursPassed.isNotEmpty) ...[
                            const AppSvgWrapper(
                              Images.timerFilledIcon,
                              color: ColorWrapper.onLayerWarning,
                              width: 16,
                              height: 16,
                            ),
                            const Gap(4),
                            Text(
                              '${widget.imageListItem.hoursPassed}hrs',
                              // '5hrs',
                              style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerWarning),
                            ),
                          ],
                        ],
                      ),
                      BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
                        buildWhen: (previous, current) =>
                            previous.galleryRemarkDatesStatus != current.galleryRemarkDatesStatus ||
                            previous.galleryImageDetailsStatus != current.galleryImageDetailsStatus,
                        builder: (context, state) {
                          if (state.galleryRemarkDatesStatus.isSuccess && state.galleryImageDetailsStatus.isSuccess) {
                            return AppTitleValueWrapper.list(
                              "Ticket Created On",
                              state.imageDetailsModel!.createdDate,
                              // "28 Jan 2024, 11:48 AM",
                              isExpanded: false,
                            );
                          }

                          return const SmallCircularLoader();
                        },
                      ),
                    ],
                  ),
                  const Divider(
                    color: ColorWrapper.borderDefault,
                    height: 16,
                  ),
                  BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
                    customStatusExtractor: (state) => state.galleryRemarkDatesStatus,
                    buildWhen: (previous, current) =>
                        previous.galleryRemarkDatesStatus != current.galleryRemarkDatesStatus ||
                        previous.galleryImageDetailsStatus != current.galleryImageDetailsStatus,
                    onSuccess: (context, state) {
                      return WebDropdown2Wrapper<String>(
                        onChanged: (value) {
                          print("Onchanged called ${value}");
                          widget.atmDetailsBloc.add(GetADGImageDetailsEvent(
                              atmId: state.atmId,
                              ticketNumber: widget.imageListItem.ticketNumber,
                              lastModified: value!));
                        },
                        label: "Remark Updated On",
                        boxConstraints: const BoxConstraints(minWidth: double.maxFinite, maxWidth: double.maxFinite),
                        items: state.imageRemarkModelList
                            .map((e) => DropdownMenuItem(
                                  value: e.formattedEtaDateTime,
                                  child: Text(e.formattedEtaDateTime),
                                ))
                            .toList(),
                        value: state.selectedRemarkDate,
                      );
                    },
                  ),
                  const Gap(16),
                  Expanded(
                    child: BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
                      buildWhen: (previous, current) =>
                          previous.galleryRemarkDatesStatus != current.galleryRemarkDatesStatus ||
                          previous.galleryImageDetailsStatus != current.galleryImageDetailsStatus,
                      builder: (context, state) {
                        if (state.galleryRemarkDatesStatus.isSuccess && state.galleryImageDetailsStatus.isSuccess) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${state.imageDetailsModel!.documentsList.length} Attachments',
                                    style:
                                        TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      WebImageDownloader().downloadImagesAsZip(state.imageDetailsModel!.documentsList,
                                          zipFileName: "Attachment.zip");
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        AppSvgWrapper(
                                          Images.downloadIcon,
                                          height: 16,
                                          width: 16,
                                        ),
                                        Gap(4),
                                        Text(
                                          "Download all as ZIP",
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 12, color: ColorWrapper.primaryColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Gap(8),
                              SizedBox(
                                height: 40,
                                width: double.infinity,
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: state.imageDetailsModel!.documentsList.length,
                                  scrollDirection: Axis.horizontal,
                                  separatorBuilder: (context, index) => const SizedBox(
                                    width: 8,
                                  ),
                                  itemBuilder: (context, index) {
                                    return Container(
                                        clipBehavior: Clip.hardEdge,
                                        constraints: BoxConstraints(minWidth: 80, maxWidth: 80),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color:
                                                currentImage == index ? ColorWrapper.primaryColor : Colors.transparent,
                                          ),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            currentImage = index;
                                            pageController.animateToPage(currentImage,
                                                duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                                            setState(() {});
                                          },
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(4),
                                            child: Image.network(
                                              state.imageDetailsModel!.documentsList[index],
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ));
                                  },
                                ),
                              ),
                              Gap(16),
                              Expanded(
                                child: Stack(
                                  fit: StackFit.loose,
                                  alignment: AlignmentDirectional.center,
                                  children: [
                                    PageView(
                                        physics: NeverScrollableScrollPhysics(),
                                        controller: pageController,
                                        children: state.imageDetailsModel!.documentsList
                                            .map((e) => Container(
                                                  width: double.infinity,
                                                  clipBehavior: Clip.antiAlias,
                                                  constraints: BoxConstraints(maxHeight: context.heightPct(0.5)),
                                                  decoration: BoxDecoration(
                                                      color: ColorWrapper.blackColor,
                                                      borderRadius: BorderRadius.circular(8)),
                                                  child: Image.network(
                                                    e,
                                                    fit: BoxFit.fitHeight,
                                                  ),
                                                ))
                                            .toList()),

                                    /// download image menu
                                    Positioned(
                                      right: 16,
                                      top: 16,
                                      child: PopoverWrapper(
                                        onSelected: (val) {
                                          WebImageDownloader().downloadSingleImage(
                                              state.imageDetailsModel!.documentsList[currentImage]);
                                        },
                                        width: 180,
                                        offset: const Offset(0, 8),
                                        items: [
                                          PopoverItem(title: "Download"),
                                        ],
                                        backgroundColor: ColorWrapper.onLayerInverse,
                                        child: IconButton(
                                            iconSize: 32,
                                            padding: EdgeInsets.all(8),
                                            splashColor: Colors.transparent,
                                            style: IconButton.styleFrom(
                                              splashFactory: NoSplash.splashFactory,
                                              disabledBackgroundColor:
                                                  ColorWrapper.onLayerPrimary.withTransparency(0.8),
                                              backgroundColor: ColorWrapper.onLayerPrimary.withTransparency(0.8),
                                            ),
                                            color: Colors.blue,
                                            onPressed: null,
                                            icon: const AppSvgWrapper(
                                              Images.menuFilledIcon,
                                              color: ColorWrapper.onLayerInverse,
                                              height: 16,
                                              width: 16,
                                            )),
                                      ),
                                    ),

                                    /// uploaded by widget
                                    Positioned(
                                        bottom: 8,
                                        left: 8,
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: ColorWrapper.onLayerInverse,
                                              borderRadius: BorderRadius.circular(4)),
                                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          child: Text.rich(TextSpan(children: [
                                            TextSpan(
                                                text: "Uploaded by",
                                                style: TextStyleWrapper.textStyle400(
                                                    fontSize: 11, color: ColorWrapper.onLayerPrimary)),
                                            WidgetSpan(
                                                child: SizedBox(
                                              width: 4,
                                            )),
                                            TextSpan(
                                                text: state.imageDetailsModel!.lastModifiedBy.nullOrEmptyToNA,
                                                style: TextStyleWrapper.textStyle600(
                                                    fontSize: 11, color: ColorWrapper.onLayerPrimary)),
                                          ])),
                                        )),

                                    /// Image List counter widget
                                    Positioned(
                                        bottom: 8,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: ColorWrapper.onLayerPrimary.withTransparency(0.8),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "${currentImage + 1}/${state.imageDetailsModel!.documentsList.length}",
                                                  style: TextStyleWrapper.textStyle400(
                                                      fontSize: 11, color: ColorWrapper.onLayerInverse),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          if (currentImage > 0)
                                            IconButton(
                                                onPressed: () {
                                                  currentImage = currentImage - 1;
                                                  pageController.animateToPage(currentImage,
                                                      duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                                                  setState(() {});
                                                },
                                                style: IconButton.styleFrom(
                                                  splashFactory: NoSplash.splashFactory,
                                                  backgroundColor: ColorWrapper.onLayerPrimary.withTransparency(0.8),
                                                ),
                                                icon: AppSvgWrapper(
                                                  Images.arrowOutlineLeft,
                                                  height: 20,
                                                  width: 20,
                                                ))
                                          else
                                            Spacer(),
                                          if (currentImage < (state.imageDetailsModel!.documentsList.length - 1))
                                            IconButton(
                                                onPressed: () {
                                                  currentImage = currentImage + 1;
                                                  pageController.animateToPage(currentImage,
                                                      duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                                                  setState(() {});
                                                },
                                                style: IconButton.styleFrom(
                                                  splashFactory: NoSplash.splashFactory,
                                                  backgroundColor: ColorWrapper.onLayerPrimary.withTransparency(0.8),
                                                ),
                                                icon: const AppSvgWrapper(Images.arrowOutlineRight,
                                                    color: ColorWrapper.onLayerInverse, height: 20, width: 20))
                                          else
                                            Spacer(),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Gap(8),
                              Row(
                                children: [
                                  AppTitleValueWrapper.list("Owner", state.imageDetailsModel!.owner.nullOrEmptyToNA),
                                  AppTitleValueWrapper.list("Vendor", state.imageDetailsModel!.vendor.nullOrEmptyToNA),
                                  AppTitleValueWrapper.list(
                                      "Sub Call Type", state.imageDetailsModel!.subcallType.nullOrEmptyToNA),
                                ],
                              ),
                              const Divider(
                                color: ColorWrapper.borderDefault,
                                height: 16,
                              ),
                              Text(
                                state.imageDetailsModel!.internalRemark.nullOrEmptyToNA,
                                maxLines: 2,
                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                              ),
                              Gap(4),
                              Text(
                                state.imageDetailsModel!.lastModifiedBy.nullOrEmptyToNA,
                                maxLines: 2,
                                style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                              ),
                            ],
                          );
                        }

                        return Center(child: const SmallCircularLoader());
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
