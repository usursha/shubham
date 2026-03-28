import 'dart:developer';
// import 'dart:io' show File;
import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';
import 'package:ops360/app/feature/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/outline_button.dart';

class EditImageDialog extends StatefulWidget {
  const EditImageDialog({
    super.key,
    this.image,
    this.isCapture = false,
    required this.imageId,
  });
  final Uint8List? image;
  final bool isCapture;
  final String imageId;

  @override
  State<EditImageDialog> createState() => _EditImageDialogState();
}

class _EditImageDialogState extends State<EditImageDialog> {
  XFile? _pickedFile;
  Uint8List? _croppedFile;
  Uint8List? _tempImage;
  late String _imageId;

  late bool _isCapture;

  double _zoom = 1.0;

  bool _isLoading = false;

  bool _isDeleting = false;

  bool _isCapturing = false;

  late List<CameraDescription> cameras;
  CameraController? controller;
  final GlobalKey _imageKey = GlobalKey();

  @override
  initState() {
    if (widget.image != null) {
      _setInitialImage(widget.image!);
    }

    _isCapture = widget.isCapture;
    _imageId = widget.imageId;

    super.initState();
  }

  _setInitialImage(Uint8List image) {
    _pickedFile = XFile.fromData(
      image,
      name: 'downloaded.png', // give it a name
      mimeType: 'image/png', // or detect from headers
    );
    _croppedFile = image;
  }

  Future<bool> initCamera() async {
    try {
      cameras = await availableCameras();
      controller = CameraController(
        cameras[0],
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      await controller?.initialize();
      return true;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Camera is Blocked'),
          duration: Duration(seconds: 2),
        ),
      );
      return false;
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  Future<Uint8List?> _captureScaledImage() async {
    try {
      RenderRepaintBoundary boundary = _imageKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      final image = await boundary.toImage(pixelRatio: 1.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      log('error in image: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 35.w,
      height: 500,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ),
            child: Row(
              children: [
                Text(
                  _isCapture
                      ? 'Take Photo'
                      : _croppedFile != null
                          ? 'Profile Picture'
                          : 'Add Photo',
                  style: TextStyleWrapper.textStyle600(),
                ),
                const Spacer(),
                IconButton(
                    onPressed: () {
                      context.pop();
                    },
                    icon: const Icon(Icons.close))
              ],
            ),
          ),
          const Divider(),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.all(16),
            child: _isCapture
                ? _captureView()
                : _pickedFile == null
                    ? _uploadOrCaptureView()
                    : _croppedFile != null
                        ? _isDeleting
                            ? _deleteView()
                            : _ProfilePhotoView()
                        : _imageCropper(),
          ))
        ],
      ),
    );
  }

  Future<void> _uploadImage(BuildContext context, {bool isCamera = false}) async {
    final pickedFile = await ImagePicker().pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (pickedFile != null) {
      // Works on web & mobile
      final bytes = await pickedFile.readAsBytes();
      final fileSize = bytes.lengthInBytes; // in bytes

      if (fileSize > 2 * 1024 * 1024) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('File size should not exceed 2 MB'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() {
        _pickedFile = pickedFile;
      });
    }
  }

  Widget _deleteView() {
    return Column(
      children: [
        Expanded(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Delete profile photo',
              style: TextStyleWrapper.textStyle600(),
            ),
            const Gap(8),
            Text(
              'Are you sure you want to delete your profile photo?',
              style: TextStyleWrapper.textStyle400(
                color: ColorWrapper.textLightColor,
                fontSize: 14,
              ),
            )
          ],
        )),
        Gap(8),
        Row(
          children: [
            Expanded(
              child: EditPictureOutlineButton(
                text: 'No',
                onTap: () async {
                  // controller?.dispose();

                  setState(() {
                    _isDeleting = false;
                  });
                },
                textColor: Colors.black,
                // iconColor: Colors.black,
                // borderColor: Colors.black,
                // iconColor: Colors.red,
                loaderColor: ColorWrapper.blackColor,
              ),
            ),
            const Gap(16),
            BlocConsumer<ProfileBloc, ProfileState>(
              listenWhen: (previous, current) => previous.updateProfileStatus != current.updateProfileStatus,
              listener: (context, state) {
                if (state.updateProfileStatus == BlocStatus.success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Your Profile Picture Deleted!'),
                    ),
                  );
                  // getting the profile data again.
                  context.read<ProfileBloc>().add(const LoadProfileData());
                  Navigator.of(context).pop();
                } else if (state.updateProfileStatus == BlocStatus.error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('error deleting your profile picture'),
                    ),
                  );
                  setState(() {
                    _isDeleting = false;
                  });
                }
              },
              builder: (context, state) {
                return Expanded(
                  child: ButtonWrapper(
                    onTap: () {
                      if (state.updateProfileStatus == BlocStatus.loading) return;

                      context.read<ProfileBloc>().add(DeleteProfilePicture(imageId: _imageId));
                    },
                    text: 'Yes',
                    isLoading: state.updateProfileStatus == BlocStatus.loading,
                  ),
                );
              },
            )
          ],
        )
      ],
    );
  }

  Widget _uploadOrCaptureView() {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: 100.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'You can take a new photo or upload one from your device',
                  style: TextStyleWrapper.textStyle500(color: ColorWrapper.textLightColor, fontSize: 15),
                ),
                const Gap(32),
                SizedBox(
                  width: 24.w,
                  child: Row(
                    // mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset('assets/images/dummy_pic_1.svg'),
                      SvgPicture.asset('assets/images/dummy_pic_2.svg'),
                      SvgPicture.asset('assets/images/dummy_pic_3.svg')
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        Gap(16),
        Row(
          children: [
            Expanded(
                child: EditPictureOutlineButton(
              text: 'Capture',
              leadingIcon: 'assets/images/camera_icon.svg',
              isLoading: _isLoading,
              splashColor: Colors.red,
              loaderColor: ColorWrapper.blackColor,

              onTap: () async {
                if (_isLoading) return;
                setState(() {
                  _isLoading = true;
                });

                final val = await initCamera();
                if (!val) {
                  context.pop();
                  return;
                }

                setState(() {
                  _isCapture = true;
                  _isLoading = false;
                });
              },
              textColor: Colors.black,
              iconColor: Colors.black,
              // borderColor: Colors.black,
            )),
            const Gap(16),
            Expanded(
                child: EditPictureOutlineButton(
                    loaderColor: ColorWrapper.blackColor,
                    text: 'Upload',
                    leadingIcon: 'assets/images/upload.svg',
                    textColor: Colors.black,
                    iconColor: Colors.black,
                    // borderColor: Colors.black,
                    onTap: () {
                      _uploadImage(context, isCamera: false);
                    })),
          ],
        )
      ],
    );
  }

  Widget _captureView() {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: 100.w,
            child: CameraPreview(controller!),
          ),
        ),
        Gap(16),
        Row(
          children: [
            EditPictureOutlineButton(
              text: 'Cancel',
              onTap: () async {
                controller?.dispose();

                setState(() {
                  _isCapture = false;
                  controller = null;
                });
              },
              textColor: Colors.black,
              iconColor: Colors.black,
              loaderColor: ColorWrapper.blackColor,
              // borderColor: Colors.black,
            ),
            const Spacer(),
            ButtonWrapper(
                text: 'Capture',
                leadingIcon: 'assets/images/camera_icon.svg',
                textColor: Colors.white,
                leadingIconColor: Colors.white,

                // borderColor: Colors.black,
                isLoading: _isLoading,
                onTap: () async {
                  if (_isLoading) return;
                  setState(() {
                    _isLoading = true;
                  });
                  // _uploadImage(isCamera: false);
                  _pickedFile = await controller?.takePicture();
                  await controller?.dispose();
                  setState(() {
                    controller = null;
                    _isCapture = false;
                    _isLoading = false;
                  });
                }),
          ],
        )
      ],
    );
  }

  Widget _ProfilePhotoView() {
    return Column(
      children: [
        Expanded(
            child: Column(
          children: [
            CircleAvatar(
              radius: 150,
              backgroundImage: MemoryImage(_croppedFile!),
            ),
            const Gap(8),
            IconButton(
              onPressed: () {
                setState(() {
                  _isDeleting = true;
                });
              },
              icon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset('assets/images/delete_icon.svg'),
                  const Gap(8),
                  Text(
                    'Delete',
                    style: TextStyleWrapper.textStyle400(
                      color: ColorWrapper.activePressedBackgroundColor,
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            ),
          ],
        )),
        Gap(8),
        Row(
          children: [
            EditPictureOutlineButton(
              text: 'Edit',
              leadingIcon: 'assets/images/edit_icon.svg',
              onTap: () async {
                // controller?.dispose();

                setState(() {
                  _croppedFile = null;
                });
              },
              textColor: Colors.black,
              // iconColor: Colors.black,
              // borderColor: Colors.black,
              // iconColor: Colors.red,
              loaderColor: ColorWrapper.blackColor,
            ),
            const Spacer(),
            EditPictureOutlineButton(
              text: 'Recapture',
              leadingIcon: 'assets/images/camera_icon.svg',
              isLoading: _isLoading,
              onTap: () async {
                if (_isLoading) return;
                setState(() {
                  _isLoading = true;
                });

                final val = await initCamera();
                if (!val) {
                  context.pop();
                  return;
                }
                setState(() {
                  _zoom = 1.0;
                  _croppedFile = null;
                  _isCapture = true;
                  _pickedFile = null;
                  _isLoading = false;
                });
              },
              textColor: ColorWrapper.activePressedBackgroundColor,
              borderColor: ColorWrapper.activePressedBackgroundColor,
              iconColor: ColorWrapper.activePressedBackgroundColor,
              loaderColor: ColorWrapper.activePressedBackgroundColor,

              // borderColor: Colors.black,
            ),
          ],
        )
      ],
    );
  }

  Widget _imageCropper() {
    if (_pickedFile != null) {
      final path = _pickedFile!.path;
      return Column(
        children: [
          SizedBox(
            height: 300,
            child: Stack(
              children: [
                RepaintBoundary(
                  key: _imageKey,
                  child: ClipRRect(
                    child: Transform.scale(
                      scale: _zoom,
                      child: SizedBox(
                          height: 100.h,
                          width: 100.w,
                          child: Image.network(
                            path,
                            fit: BoxFit.contain,
                          )),
                    ),
                  ),
                ),
                CustomPaint(
                  size: Size(double.infinity, double.infinity),
                  painter: HolePainter(),
                )
              ],
            ),
          ),
          Row(
            children: [
              Text(
                'Crop',
                style: TextStyleWrapper.textStyle400(fontSize: 14),
              ),
              const Gap(16),
              Expanded(
                child: Slider(
                  thumbColor: ColorWrapper.activePressedBackgroundColor,
                  activeColor: ColorWrapper.activePressedBackgroundColor,
                  value: _zoom,
                  min: 1.0,
                  max: 3.0,
                  onChanged: (value) => setState(() => _zoom = value),
                ),
              ),
            ],
          ),
          Row(
            children: [
              EditPictureOutlineButton(
                text: 'Recapture',
                leadingIcon: 'assets/images/camera_icon.svg',
                isLoading: _isLoading,
                onTap: () async {
                  if (_isLoading) return;
                  setState(() {
                    _isLoading = true;
                  });

                  final val = await initCamera();
                  if (!val) {
                    context.pop();
                    return;
                  }
                  setState(() {
                    _zoom = 1.0;
                    _croppedFile = null;
                    _isCapture = true;
                    _pickedFile = null;
                    _isLoading = false;
                  });
                },
                textColor: ColorWrapper.activePressedBackgroundColor,
                borderColor: ColorWrapper.activePressedBackgroundColor,
                iconColor: ColorWrapper.activePressedBackgroundColor,
                loaderColor: ColorWrapper.activePressedBackgroundColor,
                // borderColor: Colors.black,
              ),
              const Spacer(),
              BlocConsumer<ProfileBloc, ProfileState>(
                listenWhen: (previous, current) => previous.updateProfileStatus != current.updateProfileStatus,
                listener: (context, state) {
                  log('status: ${state.updateProfileStatus}');
                  if (state.updateProfileStatus == BlocStatus.success) {
                    setState(() {
                      _croppedFile = _tempImage;
                      _tempImage = null;
                    });
                    // getting the profile data again.
                    context.read<ProfileBloc>().add(const LoadProfileData());
                  } else if (state.updateProfileStatus == BlocStatus.error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Error in uploading profile picture!'),
                      ),
                    );
                    Navigator.of(context).pop();
                  }
                },
                builder: (context, state) {
                  return ButtonWrapper(
                    text: 'Save',
                    leadingIcon: 'assets/images/save_icon.svg',
                    isLoading: _isCapturing || state.updateProfileStatus == BlocStatus.loading,
                    onTap: () async {
                      if (state.updateProfileStatus == BlocStatus.loading || _isCapturing) return;
                      setState(() {
                        _isCapturing = true;
                      });
                      _tempImage = await _captureScaledImage();
                      setState(() {
                        _isCapturing = false;
                      });
                      if (_tempImage != null) {
                        context.read<ProfileBloc>().add(UploadProfilePic(
                              image: _tempImage!,
                              imageName: '${state.profileEntity!.profileResponseModel.personalDetails.fullName}_profile',
                            ));
                      }
                    },
                    textColor: ColorWrapper.whiteColor,
                    leadingIconColor: ColorWrapper.whiteColor,
                    buttonColor: ColorWrapper.activePressedBackgroundColor,
                  );
                },
              )
            ],
          )
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}

class HolePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());
    final paint = Paint()..color = Colors.black.withOpacity(0.7);
    canvas.drawRect(Offset.zero & size, paint);

    final holePaint = Paint()..blendMode = BlendMode.clear;

    canvas.drawCircle(size.center(Offset.zero), 150, holePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
