import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http show get;
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/edit_image_dialog.dart';

@RoutePage(name: "ProfileRoute")
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  createState() => _ProfilePage();
}

class _ProfilePage extends State<ProfilePage> {
  late ProfileBloc profileBloc;
  Uint8List? image;

  @override
  void initState() {
    profileBloc = ProfileBloc(
      profileUc: serviceLocator(),
      uploadProfilePic: serviceLocator(),
      deleteProfilePicUseCase: serviceLocator(),
    )..add(const LoadProfileData());
    super.initState();
  }

  Future<void> _fetchAndSetImage(String imageId) async {
    try {
      final response = await http.get(
        Uri.parse(ApiEndpoints.viewProfilePic + imageId),
        headers: await ApiHeader.getTokenHeader(),
      );

      if (response.statusCode == 200) {
        // Create XFile from bytes (works on web)
        setState(() {
          image = response.bodyBytes;
        });
      } else {
        debugPrint('Failed to load image: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error fetching image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => profileBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: Padding(
              padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Profile details",
                          style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                        ),
                      ],
                    ),
                    const Gap(4),
                    Text(
                      "Update your profile details, language settings, and account preferences.",
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                    ),
                    const Gap(16),
                    Container(
                      width: 100.w,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                      child: BlocConsumer<ProfileBloc, ProfileState>(
                        listener: (context, state) {
                          if (state.status.isSuccess) {
                            _fetchAndSetImage(state.profileEntity!.profileResponseModel.personalDetails.profileImageId);
                          }
                        },
                        builder: (context, state) {
                          if (state.status.isLoading || state.status.isInitial) {
                            return const SizedBox(height: 200, child: Center(child: SmallCircularLoader()));
                          }

                          if (state.status.isError) {
                            return SizedBox(
                                height: 100,
                                child: Center(
                                    child: Text(
                                  state.errorMsg,
                                  maxLines: 10,
                                )));
                          }

                          if (state.status.isSuccess) {
                            List<String> parts = state.profileEntity!.profileResponseModel.personalDetails.fullName.split(" ");
                            return Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 85,
                                    width: 100.w,
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 30),
                                          child: Image.asset(
                                            "assets/images/profile_cover.png",
                                            fit: BoxFit.fill,
                                            height: 85,
                                            width: 100.w,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              onTap: () async {
                                                await showDialog(
                                                  context: context,
                                                  barrierDismissible: false,
                                                  builder: (dialogContext) {
                                                    return BlocProvider.value(
                                                      value: context.read<ProfileBloc>(),
                                                      child: Dialog(
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                        backgroundColor: Colors.white,
                                                        child: EditImageDialog(
                                                          imageId: state.profileEntity!.profileResponseModel.personalDetails.profileImageId,
                                                          image: state.profileEntity!.profileResponseModel.personalDetails.profileImageId.isEmpty
                                                              ? null
                                                              : image,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                              child: Stack(
                                                alignment: Alignment.bottomRight,
                                                children: [
                                                  CircleAvatar(
                                                    radius: 42.5,
                                                    // backgroundColor: const Color(0xFFC6B1DE),
                                                    backgroundImage: state.profileEntity!.profileResponseModel.personalDetails.profileImageId.isEmpty
                                                        ? null
                                                        : image != null
                                                            ? MemoryImage(image!)
                                                            : null,
                                                    child: state.profileEntity!.profileResponseModel.personalDetails.profileImageId.isEmpty
                                                        ? Text(
                                                            "${parts.first[0]}${parts.last[0]}",
                                                            style: TextStyleWrapper.textStyle600(fontSize: 26, color: const Color(0xFF341A51)),
                                                          )
                                                        : null,
                                                  ),
                                                  SvgPicture.asset("assets/images/edit_profile_icon.svg")
                                                ],
                                              ),
                                            ),
                                            const Gap(30),
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "${state.profileEntity!.profileResponseModel.personalDetails.fullName}",
                                                  style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                                                ),
                                                Text(
                                                  "Channel Manager",
                                                  style: TextStyleWrapper.textStyle400(
                                                    fontSize: 15,
                                                    color: ColorWrapper.onLayerTertiary,
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const Gap(16),
                                  Text(
                                    "Personal Details",
                                    style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                                  ),
                                  const Gap(8),
                                  Row(
                                    spacing: 16,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Full Name",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.personalDetails.fullName}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Date of Birth",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "${state.profileEntity!.profileResponseModel.personalDetails.dateOfBirth}",
                                                    style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                                  ),
                                                  const Gap(8),
                                                  SvgPicture.asset(
                                                    "assets/images/calendar_icon.svg",
                                                    color: ColorWrapper.onLayerTertiary,
                                                  )
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Phone Number",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.personalDetails.phoneNumber}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Personal Email Address",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.personalDetails.personalEmailAddress}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Gap(16),
                                  Row(
                                    spacing: 16,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Permanent Address",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 46.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.personalDetails.permanentAddress}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Current Address (Base Location)",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 46.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.personalDetails.currentAddress}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            ),
                                            const Gap(4),
                                            Row(
                                              children: [
                                                Text(
                                                  "Update your current address by capturing the latitude and longitude.",
                                                  style: TextStyleWrapper.textStyle400(fontSize: 12, color: ColorWrapper.onLayerSecondary),
                                                ),
                                                const Gap(16),
                                                Row(
                                                  children: [
                                                    SvgPicture.asset("assets/images/gps_icon.svg"),
                                                    const Gap(4),
                                                    Text(
                                                      "Capture Location",
                                                      style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerInteractive),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Gap(25),
                                  Text(
                                    "Work Details",
                                    style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                                  ),
                                  const Gap(8),
                                  Row(
                                    spacing: 16,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Employee ID",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.workDetails.employeeId}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Date of Joining",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.workDetails.dateOfJoining}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Circle/Area",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 46.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.workDetails.area}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      const Gap(0)
                                    ],
                                  ),
                                  const Gap(16),
                                  Row(
                                    spacing: 16,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Work Email Address",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.workDetails.workEmailAddress}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "ATMs Assigned",
                                                  style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                                ),
                                                Column(
                                                  children: [
                                                    Text(
                                                      "Index of ATMs",
                                                      style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.buttonsPrimary),
                                                    ),
                                                    Container(
                                                      width: 80,
                                                      height: 1,
                                                      color: ColorWrapper.buttonsPrimary,
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.workDetails.atmAssigned}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Channel Executives Assigned",
                                                  style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                                ),
                                                Column(
                                                  children: [
                                                    Text(
                                                      "Index of CEs",
                                                      style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.buttonsPrimary),
                                                    ),
                                                    Container(
                                                      width: 80,
                                                      height: 1,
                                                      color: ColorWrapper.buttonsPrimary,
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const Gap(4),
                                            Container(
                                              width: 23.w,
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  color: const Color(0xFFF0F0F0),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                "${state.profileEntity!.profileResponseModel.workDetails.channelExecutivesAssigned}",
                                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      const Expanded(child: Gap(0))
                                    ],
                                  ),
                                  const Gap(25),
                                  Text(
                                    "Organization Hierarchy",
                                    style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
                                  ),
                                  const Gap(8),
                                  Row(
                                    children: state.profileEntity!.profileResponseModel.organizationHierarchy.map((org) {
                                      List<String> parts = org.username.trim().split(" ");
                                      return Row(
                                        children: [
                                          Container(
                                            width: 22.5.w,
                                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(4), border: Border.all(color: ColorWrapper.onLayerSuccess)),
                                            child: Row(
                                              children: [
                                                CircleAvatar(
                                                  backgroundColor: const Color(0xFFC6B1DE),
                                                  radius: 20,
                                                  child: Text(
                                                    "${parts.first[0]}${parts.last[0]}".toUpperCase(),
                                                    style: TextStyleWrapper.textStyle600(fontSize: 16, color: const Color(0xFF341A51)),
                                                  ),
                                                ),
                                                const Gap(16),
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "${org.username}",
                                                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                                    ),
                                                    Text(
                                                      "${org.designation}",
                                                      style: TextStyleWrapper.textStyle400(
                                                        fontSize: 12,
                                                        color: ColorWrapper.onLayerTertiary,
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          if (org != state.profileEntity!.profileResponseModel.organizationHierarchy.last)
                                            SvgPicture.asset("assets/images/profile_arrow_icon.svg"),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                  const Gap(8),
                                ],
                              ),
                            );
                          }
                          return const Gap(0);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
