import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/need_help_widget.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/quick_actions_wrap.dart';

import '../widgets/faq_content.dart';
import '../widgets/generally_asked_questions.dart';

@RoutePage()
class QuickFAQPage extends StatelessWidget {
  const QuickFAQPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, ori, sty) {
        return Scaffold(
          backgroundColor: ColorWrapper.controlBGColor,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Gap(8.px),
                      InkWell(
                        onTap: () => context.router.pop(),
                        child: Row(
                          children: [
                            Text(
                              "Help and FAQ",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14.px,
                                  color: ColorWrapper.breadCrumbsColor),
                            ),
                            Gap(4.px),
                            SvgPicture.asset(
                                'assets/images/helpfaq/caret_right_icon.svg',
                                color: ColorWrapper.breadCrumbsColor)
                            // Icon(Icons.arrow_forward_ios_outlined,
                            //     color: ColorWrapper.breadCrumbsColor),
                          ],
                        ),
                      ),
                      Gap(8.px),
                      Text(
                        "Quick FAQs",
                        style: TextStyleWrapper.textStyle600(
                          color: ColorWrapper.blackColor1,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "Find answers to some frequently asked questions about OPS 360.",
                        style: TextStyleWrapper.textStyle400(
                          color: ColorWrapper.greyColorLight,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const NeedMoreHelpWidget()
                ],
              ),
              const Gap(16),
              AutocompleteTextFieldWrapper(
                hintText: "Search",
                controller: TextEditingController(),
                // onChange: (value) {},
                // backgroundColor: ColorWrapper.whiteColor,
                items: [],
                onChanged: (value) {},
              ),
              const Gap(16),
              const Expanded(child: FAQContentWithTabs()),
            ],
          ),
        );
      },
      context: context,
    );
  }
}
