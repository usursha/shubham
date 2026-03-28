import 'package:ceworkflow/app/feature/absent_request/presentation/pages/absent_request_page.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/pages/auth_screen.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/announcement_card_wrapper/announcement_card_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class BackToLoginPage extends StatefulWidget {
  BackToLoginPage({super.key});

  @override
  State<BackToLoginPage> createState() => _BackToLoginPageState();
}

class _BackToLoginPageState extends State<BackToLoginPage> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  MyConnectivity _connectivity = MyConnectivity.instance;
  Map _source = {ConnectivityResult.mobile: false};

  @override
  void initState() {
    super.initState();
    _connectivity.initialise();
    _connectivity.myStream.listen((source) {
      if (mounted) {
        setState(() => _source = source);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
          return Scaffold(
              backgroundColor: ColorWrapper.whiteColor,
              appBar: AppBar(
                leadingWidth: 48,
                leading: InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AuthScreen()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16, top: 16, left: 16),
                    child: SvgPicture.asset(
                      "assets/figma_2/icons/back_arrow.svg",
                      width: 20.sp,
                      height: 20.sp,
                    ),
                  ),
                ),
                title: Text(
                  "Back to Login",
                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.appBarTitleColor, fontSize: 16.sp),
                ),
              ),
              body: Container(
                width: 100.w,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Hi, ",
                          style: TextStyleWrapper.textStyle400(fontSize: 24, color: Color(0xFF4D4D4D)),
                        ),
                        Text(
                          "Arjun M.",
                          style: TextStyleWrapper.textStyle600(fontSize: 24, color: Color(0xFF222222)),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Text(
                      "You’ve successfully logged out for today.",
                      maxLines: 5,
                      style: TextStyleWrapper.textStyle600(fontSize: 18, color: ColorWrapper.onLayerPrimary),
                    ),
                    const Gap(8),
                    RichText(
                      text: TextSpan(
                        text: 'To help us plan ahead, are you available to use the app tomorrow ',
                        style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                        children: <TextSpan>[
                          TextSpan(
                            text: "(${DateFormat('dd MMM yyyy').format(DateTime.now().add(Duration(days: 1)))})",
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                          ),
                          TextSpan(
                            text: '?',
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                    const Gap(40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OutlineButtonWrapper(
                          text: "Not Available",
                          width: 50.w - 24,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => AbsentRequestPage()));
                          },
                          borderColor: ColorWrapper.layerSecondary,
                          textColor: ColorWrapper.layerSecondary,
                        ),
                        ButtonWrapper(
                          text: "Available",
                          width: 50.w - 24,
                          onTap: () {
                            AnnouncementCardWrapper.displayCard(
                                context: context,
                                height: 330,
                                messageType: MessageType.success,
                                submitButtonText: "Yes",
                                isButtonShow: false,
                                title: "Success",
                                child: ButtonWrapper(
                                    width: 100.w,
                                    text: "Okay",
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => AuthScreen()));
                                    }),
                                subTitle:
                                    "Your availability for the date ${DateFormat('dd MMM yyyy').format(DateTime.now().add(Duration(days: 1)))} has been successfully shared with your Reporting Manager.",
                                onSubmitClick: () async {});
                          },
                          buttonColor: ColorWrapper.layerSecondary,
                        )
                      ],
                    )
                  ],
                ),
              ));
        });
  }
}
