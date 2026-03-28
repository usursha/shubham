
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/init_controller.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/loginController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

import 'package:url_launcher/url_launcher.dart';

class AppVersionIssueScreen extends ConsumerStatefulWidget {
  const AppVersionIssueScreen({super.key});

  @override
  ConsumerState<AppVersionIssueScreen> createState() => _AppVersionIssueScreenState();
}

class _AppVersionIssueScreenState extends ConsumerState<AppVersionIssueScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ref.watch(loginController).SSLCertificateExpired ?
        Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/images/login/red_exclamation.svg',
                  width: 50,
                  height: 50,
                ),
                const SizedBox(height: 20,),
                Text(
                  "The certificate has expired or is invalid",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.red,
                      fontWeight: FontWeight.w600
                  ),
                ),
              ],
            ),
          ),
        ) :
        ref.watch(appInitController).appConfigResponseModel == null ?
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/images/login/red_exclamation.svg',
                width: 50,
                height: 50,
              ),
              const SizedBox(height: 20,),
              Text(
                "Something went wrong, Please Try again later",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.red,
                    fontWeight: FontWeight.w600
                ),
              ),
            ],
          ),
        )
            : Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0XFFF2F2F2),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 1.0,
                      offset: const Offset(0.0, 2.0)),
                ],
                borderRadius: const BorderRadius.all(
                  Radius.circular(200),
                ),
              ),
              height: 120,
              width: 120,
              padding: EdgeInsets.all(20),
              child: SvgPicture.asset(
                  'assets/images/login/red_exclamation.svg',
                width: 20,
                height: 20,
              ),
            ),
            SizedBox(
              height: 50,
            ),
            Text(
              'Old version ',
              style: TextStyleWrapper.textStyle700(
                color: Color(0xFF2D2D2D),
                fontSize: 22
              )
            ),

            const SizedBox(height: 20,),

            Text.rich(
                TextSpan(
                    text:'Current Version: ',
                    style: TextStyleWrapper.textStyle400(
                        color: Color(0xFF737373),
                        fontSize: 15
                    ),
                    children: <InlineSpan>[
                      TextSpan(
                          text: '${ref.watch(appInitController).version}',
                          style: TextStyleWrapper.textStyle600(
                              color: Color(0xFF2D2D2D),
                              fontSize: 17
                          )
                      )
                    ]
                )
            ),

            Text.rich(
                TextSpan(
                    text:'New Version: ',
                    style: TextStyleWrapper.textStyle400(
                        color: Color(0xFF737373),
                        fontSize: 15
                    ),
                    children: <InlineSpan>[
                      TextSpan(
                          text: '${ref.watch(appInitController).appConfigResponseModel?.data.version ?? 'N/A'}',
                          style: TextStyleWrapper.textStyle600(
                              color: Color(0xFF2D2D2D),
                              fontSize: 17
                          )
                      )
                    ]
                )
            ),

            const SizedBox(height: 50,),

            Text(
              'Please install new version',
                style: TextStyleWrapper.textStyle400(
                    color: Color(0xFF737373),
                    fontSize: 14
                )
            ),

            // const SizedBox(height: 10,),
            //
            // InkWell(
            //   onTap: () async
            //   {
            //     String apkUrl = ref.watch(appInitController).appConfigResponseModel!.data.apkUrl;
            //     final Uri url = Uri.parse(apkUrl);
            //     if (!await launchUrl(url)) {
            //      throw Exception('Could not launch $url');
            //     }else{
            //         final AndroidIntent intent = AndroidIntent(
            //           action: 'action_application_details_settings',
            //           data: 'com.hpy.ceworkflow', // replace com.example.app with your applicationId
            //         );
            //         await intent.launch();
            //
            //       // SystemNavigator.pop();
            //     }
            //   },
            //   child: Container(
            //     decoration: BoxDecoration(
            //       color: CeColors.redColor,
            //       borderRadius: BorderRadius.circular(10)
            //     ),
            //     padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
            //     child: Text(
            //       "Update Now",
            //       style: TextStyleWrapper.textStyle400(color: Colors.white,fontSize: 15),
            //     ),
            //   ),
            // )
          ],
        ),
      ],
    ));
  }
}
