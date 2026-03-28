import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/card_wrapper/card_wrapper.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/article_card.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/need_help_widget.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/quick_actions_wrap.dart';
import 'package:ops360/commons/images/images.dart';

import '../widgets/generally_asked_questions.dart';

@RoutePage()
class ArticlesPage extends StatefulWidget {
  const ArticlesPage({super.key});

  @override
  State<ArticlesPage> createState() => _ArticlesPageState();
}

class _ArticlesPageState extends State<ArticlesPage> {
  int index = 0;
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
                InkWell(
                  onTap: () => context.router.pop(),
                  child: Row(
                    children: [
                      Gap(8.px),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Articles",
                          style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.blackColor1,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          "Articles on how to get started using OPS 360",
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
                  "Tags",
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16.px,
                  ),
                ),
                const Gap(16),
                //TODO: Tags

                // Gap(16.px),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // const Expanded(
                    //   child: Wrap(
                    //     children: [
                    //       Card(
                    //         color: ColorWrapper.greyColor2,
                    //         child: Padding(
                    //           padding: EdgeInsets.all(8.0),
                    //           child: Text('Lorem ipsum'),
                    //         ),
                    //       ),
                    //       Card(
                    //         color: ColorWrapper.greyColor2,
                    //         child: Padding(
                    //           padding: EdgeInsets.all(8.0),
                    //           child: Text('Lorem ipsum'),
                    //         ),
                    //       ),
                    //       Card(
                    //         color: ColorWrapper.greyColor2,
                    //         child: Padding(
                    //           padding: EdgeInsets.all(8.0),
                    //           child: Text('Lorem ipsum'),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),

                    WebSegmentControlWrapper(
                        backgroundColor: ColorWrapper.onLayerInverse,
                        height: 44,
                        imageMargin: EdgeInsets.zero,
                        selectedThumbColor: Colors.transparent,
                        unselectedTextColor: ColorWrapper.disableControlColor,
                        selectedTextColor: ColorWrapper.controlColor,
                        children: [
                          WebSegmentItem(
                              count: 0,
                              isBadge: false,
                              image: Images.listViewIcon),
                          WebSegmentItem(
                              count: 0,
                              isBadge: false,
                              image: Images.gridViewIcon),
                        ],
                        enableBorder: true,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        borderColor: ColorWrapper.borderColor,
                        enableBadge: false,
                        enableCount: false,
                        index: index,
                        onChange: (value) {
                          print(value);
                          if (value == null) return;
                          setState(() {
                            index = value;
                          });
                        }),
                  ],
                ),
                Gap(16.px),
                if (index == 0)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    itemBuilder: (context, index) => Padding(
                      padding: EdgeInsets.all(8.0.px),
                      child: const ListArticleCard(
                        imagePath: "assets/dummy_images/1.png",
                        title:
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit Sed malesuada varius',
                        subtitle:
                            'Lorem ipsum dolor sit amet consectetur. Facilisi hac ultrices sem ut. Pulvinar sit sodales non dis enim amet magna. Cras accumsan in tortor est et varius orci. Accumsan pretium rhoncus et felis ridiculus pellentesque pellentesque consectetur.',
                        publishedAt: "Published:10 May 2025, 09:30 AM",
                        readDuration: "8",
                      ),
                    ),
                  )
                else if (index == 1)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4, mainAxisSpacing: 8),
                    itemBuilder: (context, index) => const GridArticleCard(
                      imagePath: "assets/dummy_images/1.png",
                      title:
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit Sed malesuada varius',
                      subtitle:
                          'Lorem ipsum dolor sit amet consectetur. Facilisi hac ultrices sem ut. Pulvinar sit sodales non dis enim amet magna. Cras accumsan in tortor est et varius orci. Accumsan pretium rhoncus et felis ridiculus pellentesque pellentesque consectetur.',
                      publishedAt: "Published:10 May 2025, 09:30 AM",
                      readDuration: "8",
                    ),
                  )
              ],
            ),
          ),
        );
      },
      context: context,
    );
  }
}
