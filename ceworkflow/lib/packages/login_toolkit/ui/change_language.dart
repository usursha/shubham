import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/languageController.dart';
import 'package:ceworkflow/packages/login_toolkit/ui/language_screen.dart';
import 'package:ceworkflow/packages/login_toolkit/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../app/models/telemetry/telemetry_model.dart';

class ChangeLanguage extends ConsumerStatefulWidget {
  const ChangeLanguage({super.key});

  @override
  ConsumerState<ChangeLanguage> createState() => _ChangeLanguageState();
}

class _ChangeLanguageState extends ConsumerState<ChangeLanguage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(languageController).getLanguage();
      ref.watch(languageController).getUserDetails();
      // ref.watch(homeScreenController).getHomeScreen(ref);
    });
  }
  String getLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
  @override
  Widget build(BuildContext context) {
    final langController = ref.watch(languageController);

    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              elevation: 0.0.px,
              leading: GestureDetector(
                onTap: ()
                {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Change Language",
                      action: "Taped on Screen Back Button"
                  ));
                  Navigator.pop(context);
                },
                child: SizedBox(
                    height: 24,
                    width: 24,
                    child: Center(
                      child: SvgPicture.asset("assets/images/back_icon.svg",
                        height: 24,
                        width: 24,),
                    )),
              ),
            ),
            backgroundColor: ColorWrapper.whiteColor,
            bottomNavigationBar: Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24,vertical: 18),
              child: CustomButtonWidget(
                  ref: ref,
                  screenName: "Change Language Screen",
                  height: 42,
                  text: 'Set Language',
                  onClick: ()
                  {
                    DialogUtils.showChangeLanguageDialog(
                        context, ref,
                        langController.selectedLanguage,
                        langController.langaugeList.firstWhere((lang) => lang.languageCode == langController.selectedLanguage).name

                    );
                  }
              ),
            ),
            body: langController.langaugeList.isEmpty ?
            Center(child: SmallCircularLoader())  :
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                        'Choose your preferred language',
                        maxLines: 3,
                        textAlign: TextAlign.start,
                        style:TextStyleWrapper.textStyle700(
                            fontSize: 22.sp,
                            letterSpacing: -0.4.px
                        )
                    ),

                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 2.h),
                        child: GridView.builder(
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            childAspectRatio: 1 / .4,
                            mainAxisSpacing: 16,
                          ),
                          itemCount: langController.langaugeList.length,
                          itemBuilder: (context, index) {
                            final language = langController.langaugeList[index];

                            return LanguageCard(
                              language: language,
                              isSelected: langController.selectedLanguage == language.languageCode,
                              onTap: () {
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Change Language",
                                    action: "Taped on Language card selected $language"
                                ));
                                langController.selectLanguage(language);
                                langController.notifyListeners();
                              },
                              colors: langController.languageColors[index],
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
}
