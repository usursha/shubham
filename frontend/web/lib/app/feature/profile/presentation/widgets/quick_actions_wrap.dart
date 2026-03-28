import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/profile/presentation/pages/help_faq_page.dart';
import 'package:ops360/app/feature/profile/presentation/widgets/quick_actions.dart';

// Make sure to import your QuickActionsForHelp class and flutter_svg

class QuickActionsForHelpWrap extends StatelessWidget {
  const QuickActionsForHelpWrap({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> helpActions = [
      {
        'title': 'Quick FAQ’s',
        'subtitle': 'Learn how to get started using OPS 360',
        'icon': 'assets/images/helpfaq/seal_question_icon.svg',
        "onTap": () {
          context.router.push(const QuickFAQRoute());
        }
      },
      {
        'title': 'Articles',
        'subtitle': 'Learn how to get started using OPS 360',
        'icon': 'assets/images/helpfaq/article_ny_times_icons.svg',
        "onTap": () {
          context.router.push(const ArticlesRoute());
        }
      },
      {
        'title': 'Step by Step Video Guides',
        'subtitle': 'Learn how to get started using OPS 360',
        'icon': 'assets/images/helpfaq/video_icon.svg',
        "onTap": () {
          context.router.push(const VideoGuidelineRoute());
        }
      },
      {
        'title': 'Documentation',
        'subtitle': 'Learn how to get started using OPS 360',
        'icon': 'assets/images/helpfaq/book_open_text_icon.svg',
        "onTap": () {
          context.router.push(const DocumentationRoute());
        }
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 16, // space between cards
          runSpacing: 16, // space between rows
          children: helpActions.map((action) {
            return QuickActionsForHelp(
              title: action['title']!,
              subtitle: action['subtitle']!,
              iconAsset: action['icon']!,
              onTap: action['onTap']!,
            );
          }).toList(),
        ),
        Gap(8.px),
        // const Align(
        //     alignment: Alignment.center,
        //     child: CarouselNavWidget(
        //       selectedIndex: 3,
        //     ))
      ],
    );
  }
}

class CarouselNavWidget extends StatelessWidget {
  final int selectedIndex;
  const CarouselNavWidget({super.key, this.selectedIndex = 0});

  @override
  Widget build(BuildContext context) {
    // SVG placeholders - replace with actual asset paths
    const String leftArrow = 'assets/images/helpfaq/caret_left_icon.svg';
    const String rightArrow = 'assets/images/helpfaq/caret_right_icon.svg';

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Left Arrow Button
        Container(
          width: 40.px,
          height: 40.px,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(20), // Circular
          ),
          child: Center(
            child: SvgPicture.asset(
              leftArrow,
              width: 22,
              height: 22,
              color: Colors.grey, // Optional icon color
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Dots
        ...List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: index == selectedIndex
                    ? const Color(0xFFD1001F)
                    : Colors.grey,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Right Arrow Button
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFD1001F), // Red background
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: SvgPicture.asset(
              rightArrow,
              width: 22,
              height: 22,
              color: Colors.white, // Optional icon color
            ),
          ),
        ),
      ],
    );
  }
}
