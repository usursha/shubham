// ignore_for_file: library_private_types_in_public_api, always_put_required_named_parameters_first

import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/languageController.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/language_list_response.dart';
import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:ceworkflow/packages/login_toolkit/res/size.dart';
import 'package:ceworkflow/packages/login_toolkit/ui/login_screen.dart';
import 'package:ceworkflow/packages/login_toolkit/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../app/models/telemetry/telemetry_model.dart';

class LanguageScreen extends ConsumerStatefulWidget {
  LanguageScreen({super.key});

  @override
  _LanguageScreenState createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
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

    return PopScope(
      canPop:false,
      onPopInvoked: (bool didPop) async{
        showDialog(
            context: context,
            builder: (context) => new AlertDialog(
              title: new Text('Are you sure?'),
              content: new Text('Do you want to exit an App'),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: new Text('No'),
                ),
                TextButton(
                  onPressed: () => SystemNavigator.pop(),
                  child: new Text('Yes'),
                ),
              ],
            ),
          );
      },
      child: ResponsiveSizer(
          context: context,
          builder: (context, orientation, screenType) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              elevation: 0.0.px,
            ),
            backgroundColor: ColorWrapper.whiteColor,
            bottomNavigationBar: Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24,vertical: 18),
              child: CustomButtonWidget(
                ref: ref,
                screenName: "Language Screen",
                height: 42,
                  text: 'Set Language',
                  onClick: ()
                  {
                    DialogUtils.showCustomDialog(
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
                                    screen: "Language Screen",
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
      ),
    );
  }
}

class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
    required this.colors
  });
  final LangaugeList language;
  final bool isSelected;
  final VoidCallback onTap;
  final ColorModel colors;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: colors.bgColor,
            borderRadius: BorderRadius.all(Radius.circular(16))
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    language.languageLevel,
                    style: TextStyleWrapper.textStyle500(
                      fontSize: 17.sp,
                      color: colors.textColor,
                    ),
                  ),
                  Text(
                    language.name,
                    style:TextStyleWrapper.textStyle400(
                      fontSize: 13.px,
                      color: ColorWrapper.blackColor1,
                    ),
              
                  ),
                ],
              ),
            ),
            isSelected ? SvgPicture.asset("assets/images/checck_circle.svg") : Container()
          ],
        ),
      ),
    );
  }
}
