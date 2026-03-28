import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/date_picker_wrapper/date_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/date_picker_wrapper/time_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/ticket_details_widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class TicketDetailsTabChildWidget extends StatefulWidget {
  final TicketDetailsBloc ticketDetailsBloc;
  final String atmNo;
  final String ticketNo;
  TicketDetailsTabChildWidget(
      {super.key,
      required this.ticketDetailsBloc,
      required this.atmNo,
      required this.ticketNo});

  @override
  State<TicketDetailsTabChildWidget> createState() =>
      _TicketDetailsTabChildWidgetState();
}

class _TicketDetailsTabChildWidgetState
    extends State<TicketDetailsTabChildWidget> {
  DateRangePickerController dateRangePickerController =
      DateRangePickerController();
  late CameraController _controller;
  Future<void>? _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    // To display the current output from the Camera,
    // create a CameraController.
    loadCamera();
  }

  loadCamera() async {
    final cameras = await availableCameras();
    _controller = CameraController(
      // Get a specific camera from the list of available cameras.
      cameras.first,
      // Define the resolution to use.
      ResolutionPreset.medium,
    );

    // Next, initialize the controller. This returns a Future.
    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TicketDetailsWidget(
          ticketDetailsBloc: widget.ticketDetailsBloc,
        ),
        const Gap(16),
        Container(
            width: 100.w,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Remarks ",
                      maxLines: 5,
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 16, color: ColorWrapper.onLayerPrimary),
                    ),
                    InkWell(
                      onTap: () {
                        context.router.push(TicketRemarkHistoryRoute());
                      },
                      child: Text(
                        "Remarks History ",
                        maxLines: 5,
                        style: TextStyleWrapper.textStyle600(
                            fontSize: 16,
                            color: ColorWrapper.onLayerInteractive),
                      ),
                    ),
                  ],
                ),
                const Gap(16),
                Row(
                  spacing: 16,
                  children: [
                    BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                      builder: (context, state) {
                        return ValueListenableBuilder(
                            valueListenable:
                                widget.ticketDetailsBloc.selectedBroadCategory,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdownWrapper(
                                errorText: state.errorMsg,
                                status: state.broadCategoryStatus,
                                boxConstraints: BoxConstraints(
                                  minWidth: (100.w / 4) - 52,
                                  maxWidth: (100.w / 4) - 52,
                                ),
                                value: selectedCeLocalValue,
                                label: "Broad Category",
                                items: state.broadCategoryEntity == null
                                    ? []
                                    : state
                                        .broadCategoryEntity!.broadCategoryDtos
                                        .map<DropdownMenuItem>(
                                            (e) => DropdownMenuItem(
                                                  value: e.category,
                                                  child: Text(e.category),
                                                ))
                                        .toList(),
                                onChanged: (value) {
                                  widget.ticketDetailsBloc.selectedBroadCategory
                                      .value = value;
                                  widget.ticketDetailsBloc
                                      .add(const LoadSubCallTypeEvent());
                                },
                              );
                            });
                      },
                    ),
                    BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                      builder: (context, state) {
                        return ValueListenableBuilder(
                            valueListenable:
                                widget.ticketDetailsBloc.selectedSubCallType,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdownWrapper(
                                status: state.subCallTypeStatus,
                                errorText: state.errorMsg,
                                boxConstraints: BoxConstraints(
                                  minWidth: (100.w / 4) - 52,
                                  maxWidth: (100.w / 4) - 52,
                                ),
                                hintText: widget.ticketDetailsBloc
                                            .selectedBroadCategory.value ==
                                        null
                                    ? state.ticketDetailsEntity != null
                                        ? state
                                            .ticketDetailsEntity!
                                            .ticketDetailsResponseModel
                                            .subcalltype
                                        : ""
                                    : "",
                                value: selectedCeLocalValue,
                                label: "Sub Call Type",
                                items: state.subCallTypeEntity == null
                                    ? []
                                    : state.subCallTypeEntity!.subCallTypeList
                                        .map<DropdownMenuItem>(
                                            (e) => DropdownMenuItem(
                                                  value: e.name,
                                                  child: Text(e.name),
                                                ))
                                        .toList(),
                                onChanged: (value) {
                                  widget.ticketDetailsBloc.selectedSubCallType
                                      .value = value;
                                  widget.ticketDetailsBloc
                                      .add(const LoadCustomerRemarkEvent());
                                },
                              );
                            });
                      },
                    ),
                    BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                      builder: (context, state) {
                        return ValueListenableBuilder(
                            valueListenable:
                                widget.ticketDetailsBloc.selectedRemark,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdownWrapper(
                                status: state.remarkStatus,
                                errorText: state.errorMsg,
                                boxConstraints: BoxConstraints(
                                  minWidth: (100.w / 4) - 52,
                                  maxWidth: (100.w / 4) - 52,
                                ),
                                value: selectedCeLocalValue,
                                label: "Type of problems (Customer)",
                                items: state.customerRemarkEntity == null
                                    ? []
                                    : state.customerRemarkEntity!.remarkLis
                                        .map<DropdownMenuItem>(
                                            (e) => DropdownMenuItem(
                                                  value: e.remarks,
                                                  child: Text(e.remarks),
                                                ))
                                        .toList(),
                                onChanged: (value) {
                                  widget.ticketDetailsBloc.selectedRemark
                                      .value = value;
                                  // ticketDetailsBloc
                                  //     .add(const LoadDropdownDataEvent());
                                },
                              );
                            });
                      },
                    ),
                  ],
                ),
                const Gap(16),
                Text(
                  "Remarks (Internal)",
                  maxLines: 5,
                  style: TextStyleWrapper.textStyle400(
                      fontSize: 14,
                      color: ColorWrapper.controlHeadingTextColor),
                ),
                const Gap(
                  4,
                ),
                BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                  builder: (context, state) {
                    return ValueListenableBuilder(
                        valueListenable:
                            widget.ticketDetailsBloc.remarkController,
                        builder: (context, controller, child) {
                          return TextField(
                            controller: controller,
                            maxLines: 2,
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                            decoration: InputDecoration(
                              hintStyle: TextStyleWrapper.textStyle600(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                              hintText: "Enter Remark",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                    color: ColorWrapper.borderDefault),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                    color: ColorWrapper.borderDefault),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                    color: ColorWrapper.borderDanger),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                    color: ColorWrapper.borderDefault),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                    color: ColorWrapper.borderDanger),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                    color: ColorWrapper.borderDefault),
                              ),
                              hoverColor: ColorWrapper.whiteColor,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                            ),
                          );
                        });
                  },
                ),
                const Gap(36),
                Text(
                  "Resolution ",
                  maxLines: 5,
                  style: TextStyleWrapper.textStyle600(
                      fontSize: 16, color: ColorWrapper.onLayerPrimary),
                ),
                const Gap(8),
                Row(
                  spacing: 16,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Date",
                          maxLines: 5,
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 14,
                              color: ColorWrapper.controlHeadingTextColor),
                        ),
                        DatePickerWrapper(
                            enablePastDate: false,
                            onChange: (value) {
                              widget.ticketDetailsBloc
                                  .add(SelectDateEvent(date: value));
                            },
                            width: (100.w / 4) - 52,
                            controller: dateRangePickerController,
                            initialSelectedRanges: null),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Time",
                          maxLines: 5,
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 14,
                              color: ColorWrapper.controlHeadingTextColor),
                        ),
                        WebTimePickerWrapper(
                            width: (100.w / 4) - 52,
                            onTimeSelected: (value) {
                              widget.ticketDetailsBloc.add(SelectTimeEvent(
                                  time: value, context: context));
                            }),
                      ],
                    ),
                    WebDropdownWrapper(
                      status: BlocStatus.success,
                      errorText: "",
                      boxConstraints: BoxConstraints(
                        minWidth: (100.w / 4) - 52,
                        maxWidth: (100.w / 4) - 52,
                      ),
                      value: "Channel Executive",
                      label: "Resolved By",
                      items: ["Channel Executive"]
                          .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                value: e,
                                child: Text(e),
                              ))
                          .toList(),
                      onChanged: (value) {
                        widget.ticketDetailsBloc.selectedRemark.value = value;
                        // ticketDetailsBloc
                        //     .add(const LoadDropdownDataEvent());
                      },
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Name",
                          maxLines: 5,
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 14,
                              color: ColorWrapper.controlHeadingTextColor),
                        ),
                        BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                          builder: (context, state) {
                            return Container(
                              width: (100.w / 4) - 52,
                              height: 40,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              alignment: Alignment.centerLeft,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: ColorWrapper.borderDefault),
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFFF0F0F0)),
                              child: Text(
                                state.ticketDetailsEntity == null
                                    ? ""
                                    : state.ticketDetailsEntity!
                                        .ticketDetailsResponseModel.ceName,
                                style: TextStyleWrapper.textStyle600(
                                    color: ColorWrapper.onLayerSecondary,
                                    fontSize: 14),
                              ),
                            );
                          },
                        )
                      ],
                    )
                  ],
                ),
                const Gap(16),
                Text(
                  "Attach Documents (Optional) ",
                  maxLines: 5,
                  style: TextStyleWrapper.textStyle600(
                      fontSize: 16, color: ColorWrapper.onLayerPrimary),
                ),
                const Gap(8),
                FutureBuilder<void>(
                  future: _initializeControllerFuture,
                  builder: (context, snapshot) {
                    print("snapshot ${snapshot.connectionState}");
                    if (snapshot.connectionState == ConnectionState.done) {
                      // If the Future is complete, display the preview.
                      return CameraPreview(_controller);
                    } else {
                      // Otherwise, display a loading indicator.
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ),
                const Gap(8),
                Row(
                  spacing: 16,
                  children: [
                    InkWell(
                      onTap: () async {
                        try {
                          final cameras = await availableCameras();
                          _controller = CameraController(
                            // Get a specific camera from the list of available cameras.
                            cameras.first,
                            // Define the resolution to use.
                            ResolutionPreset.medium,
                          );

                          // Next, initialize the controller. This returns a Future.
                          _initializeControllerFuture =
                              _controller.initialize();
                          // Ensure that the camera is initialized.
                          await _initializeControllerFuture;

                          // Attempt to take a picture and get the file `image`
                          // where it was saved.
                          final image = await _controller.takePicture();

                          if (!context.mounted) return;

                          // If the picture was taken, display it on a new screen.
                          await Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => DisplayPictureScreen(
                                // Pass the automatically generated path to
                                // the DisplayPictureScreen widget.
                                imagePath: image.path,
                              ),
                            ),
                          );
                        } catch (e) {
                          // If an error occurs, log the error to the console.
                          print(e);
                        }
                        // widget.ticketDetailsBloc
                        //     .add(CaptureImageEvent(context: context));
                      },
                      child: Container(
                        width: (100.w / 4) - 52,
                        height: 40,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: ColorWrapper.hitachiRed)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset("assets/images/camera_icon.svg",
                                color: ColorWrapper.hitachiRed),
                            const Gap(8),
                            Text(
                              "Capture",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 14, color: ColorWrapper.hitachiRed),
                            )
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        widget.ticketDetailsBloc
                            .add(SelectImageEvent(context: context));
                      },
                      child: Container(
                        width: (100.w / 4) - 52,
                        height: 40,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: ColorWrapper.hitachiRed)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                                "assets/images/attachment_icon.svg",
                                color: ColorWrapper.hitachiRed),
                            const Gap(8),
                            Text(
                              "Upload",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 14, color: ColorWrapper.hitachiRed),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                const Gap(16),
                BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                  builder: (context, state) {
                    if (state.imageStatus.isLoading) {
                      return const SizedBox(
                          height: 150,
                          child: Center(child: SmallCircularLoader()));
                    }

                    if (state.imageStatus.isError) {
                      return SizedBox(
                          height: 170,
                          child: state.errorMsg.isEmpty
                              ? const NoDataFoundWidget()
                              : Center(
                                  child: Text(
                                  state.errorMsg,
                                  maxLines: 10,
                                )));
                    }

                    if (state.imageStatus.isSuccess) {
                      return Wrap(
                        children: state.imageBytesList!.map((image) {
                          return Container(
                            width: (100.w / 4) - 52,
                            margin:
                                const EdgeInsets.only(right: 16, bottom: 16),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: ColorWrapper.borderDefault)),
                            child: Stack(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(8),
                                            topRight: Radius.circular(8)),
                                      ),
                                      child: Image.memory(
                                        image,
                                        fit: BoxFit.cover,
                                        height: 200,
                                        width: (100.w / 4) - 52,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              state.imageNames[state
                                                  .imageBytesList!
                                                  .indexOf(image)],
                                              maxLines: 2,
                                              style:
                                                  TextStyleWrapper.textStyle600(
                                                      color: ColorWrapper
                                                          .onLayerPrimary,
                                                      fontSize: 16),
                                            ),
                                          ),
                                          Text(
                                            _formatBytes(state.imageSizes[
                                                state.imageBytesList!.indexOf(
                                                    image)]), // ✅ show size
                                            style:
                                                TextStyleWrapper.textStyle600(
                                                    fontSize: 11,
                                                    color: ColorWrapper
                                                        .hitachiRed),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      );
                    }
                    return const Gap(0);
                  },
                ),
                const Gap(16),
                BlocConsumer<TicketDetailsBloc, TicketDetailsState>(
                    listener: (context, state) {
                  if (state.commentETAStatus.isSuccess) {
                    if (state.commentETAByCmEntity!.commentEtaByCmResponseModel
                            .statusCode ==
                        "Success") {
                      widget.ticketDetailsBloc.add(const ResetDataEvent());
                      ToastMessage.toastMessage(
                          context: context,
                          toastWrapperType: ToastWrapperType.success,
                          title: "Success",
                          subTitle: state.commentETAByCmEntity!
                              .commentEtaByCmResponseModel.message,
                          action: () {
                            Navigator.pop(context);
                          });
                    } else {
                      ToastMessage.toastMessage(
                          context: context,
                          toastWrapperType: ToastWrapperType.danger,
                          title: "Failed",
                          subTitle: state.commentETAByCmEntity!
                              .commentEtaByCmResponseModel.message,
                          action: () {
                            Navigator.pop(context);
                          });
                    }
                  }
                }, builder: (context, state) {
                  return Row(
                    spacing: 16,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      OutlineButtonWrapper(
                        text: "Reset",
                        onTap: () {
                          widget.ticketDetailsBloc.add(const ResetDataEvent());
                        },
                        isLoading: state.commentETAStatus.isLoading,
                      ),
                      ButtonWrapper(
                          text: "Update",
                          isLoading: state.commentETAStatus.isLoading,
                          onTap: () {
                            widget.ticketDetailsBloc.add(CommentETAByCmEvent(
                                atmNo: widget.atmNo,
                                ticketNo: widget.ticketNo));
                          })
                    ],
                  );
                }),
                const Gap(160),
              ],
            )),
      ],
    );
  }

  String _formatBytes(int bytes) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB"];
    int i = (bytes.bitLength / 10).floor(); // log2(bytes)/10 ≈ log1024
    double size = bytes / (1 << (10 * i));
    return "${size.toStringAsFixed(2)} ${suffixes[i]}";
  }
}

// A widget that displays the picture taken by the user.
class DisplayPictureScreen extends StatelessWidget {
  final String imagePath;

  const DisplayPictureScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Display the Picture')),
      // The image is stored as a file on the device. Use the `Image.file`
      // constructor with the given path to display the image.
      body: Image.network(File(imagePath).path),
    );
  }
}
