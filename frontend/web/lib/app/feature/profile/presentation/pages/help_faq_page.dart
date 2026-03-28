import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/need_help_widget.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/quick_actions_wrap.dart';

import '../widgets/generally_asked_questions.dart';

@RoutePage()
class HelpFAQPage extends StatelessWidget {
  const HelpFAQPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, ori, sty) {
        return Scaffold(
          backgroundColor: ColorWrapper.controlBGColor,
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.px),
            child: Column(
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
                        Text(
                          "Help and FAQ",
                          style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.blackColor1,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          "Find answers via OPS 360 support resources",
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
                Text(
                  "Explore Resources",
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16.px,
                  ),
                ),
                const Gap(16),
                const QuickActionsForHelpWrap(),
                const Gap(16),
                Text(
                  "Generally Asked Questions",
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16.px,
                  ),
                ),
                const Gap(16),
                const GenerallyAskedQuestions()
              ],
            ),
          ),
        );
      },
      context: context,
    );
  }
}
