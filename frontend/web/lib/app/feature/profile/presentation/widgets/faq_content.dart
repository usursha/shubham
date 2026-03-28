import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';

// class FAQContentWithTabs extends StatefulWidget {
//   const FAQContentWithTabs({super.key});

//   @override
//   State<FAQContentWithTabs> createState() => _FAQContentWithTabsState();
// }

// class _FAQContentWithTabsState extends State<FAQContentWithTabs> {
//   final ScrollController _scrollController = ScrollController();
//   final List<GlobalKey> _sectionKeys = List.generate(6, (_) => GlobalKey());
//   int _selectedTab = 0;

//   final List<String> sectionTitles = [
//     "About Dashboard",
//     "Managing the Channel Executives",
//     "ATMs and Banks",
//     "Tracking & Managing Tickets",
//     "Reports",
//     "Tracking Leaderboards"
//   ];

//   void _scrollToSection(int i) {
//     final keyContext = _sectionKeys[i].currentContext;
//     if (keyContext != null) {
//       Scrollable.ensureVisible(
//         keyContext,
//         duration: const Duration(milliseconds: 400),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   // Listen to scroll, update selected tab based on the section most near the top
//   void _onScroll() {
//     double minOffset = double.infinity;
//     int currentSection = 0;
//     for (int i = 0; i < _sectionKeys.length; i++) {
//       final keyContext = _sectionKeys[i].currentContext;
//       if (keyContext != null) {
//         final box = keyContext.findRenderObject() as RenderBox;
//         // Offset from top of scrollable area
//         final offset = box.localToGlobal(Offset.zero,
//             ancestor: context.findRenderObject());
//         if (offset.dy.abs() < minOffset) {
//           minOffset = offset.dy.abs();
//           currentSection = i;
//         }
//       }
//     }
//     if (_selectedTab != currentSection) {
//       setState(() => _selectedTab = currentSection);
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     _scrollController.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _scrollController.removeListener(_onScroll);
//     _scrollController.dispose();
//     super.dispose();
//   }

//   final List<List<Map<String, String>>> faqContentData = [
//     [
//       {
//         "How to use my dashboard?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "Why can’t I see certain ATM sites?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How to reassign tasks when an agent is unavailable?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How do I generate reports?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "TOTP setup and common issues":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//     ],
//     [
//       {
//         "How to use my dashboard?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What could be the reasons for not being able to access certain ATM locations?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What’s the process for reallocating tasks when a channel executive is unavailable?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What methods can I use to generate reports?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How do I configure TOTP and resolve common issues?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//     ],
//     [
//       {
//         "How to use my dashboard?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What could be the reasons for not being able to access certain ATM locations?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What’s the process for reallocating tasks when a channel executive is unavailable?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What methods can I use to generate reports?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How do I configure TOTP and resolve common issues?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//     ],
//     [
//       {
//         "How to use my dashboard?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What could be the reasons for not being able to access certain ATM locations?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What’s the process for reallocating tasks when a channel executive is unavailable?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What methods can I use to generate reports?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How do I configure TOTP and resolve common issues?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//     ],
//     [
//       {
//         "How to use my dashboard?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What could be the reasons for not being able to access certain ATM locations?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What’s the process for reallocating tasks when a channel executive is unavailable?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What methods can I use to generate reports?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How do I configure TOTP and resolve common issues?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//     ],
//     [
//       {
//         "What are the steps to manage my executive tasks effectively?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What could be the reasons for not being able to access certain ATM locations?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What’s the process for reallocating tasks when a channel executive is unavailable?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "What methods can I use to generate reports?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//       {
//         "How do I configure TOTP and resolve common issues?":
//             "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
//       },
//     ],
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: SingleChildScrollView(
//             controller: _scrollController,
//             padding: const EdgeInsets.only(right: 48.0, bottom: 100.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: List.generate(
//                 sectionTitles.length,
//                 (i) => TabContent(
//                   title: sectionTitles[i],
//                   key: _sectionKeys[i],
//                   content: FAQExpansionTiles(
//                     faqData: faqContentData[i],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         // Right: Vertical tab bar
//         Container(
//           width: 308.px,
//           padding: const EdgeInsets.only(top: 16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "On This Page",
//                 style: TextStyleWrapper.textStyle600(fontSize: 16.px),
//               ),
//               Gap(2.px),
//               ...List.generate(
//                 sectionTitles.length,
//                 (i) => GestureDetector(
//                   onTap: () => _scrollToSection(i),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       border: Border(
//                         left: BorderSide(
//                           color: _selectedTab == i
//                               ? ColorWrapper.layerSecondary
//                               : ColorWrapper.borderDefault,
//                           width: 1.0,
//                         ),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Gap(4.px),
//                         Padding(
//                           padding: EdgeInsets.symmetric(
//                             vertical: 4.px,
//                             horizontal: 6.px,
//                           ),
//                           child: Text(
//                             sectionTitles[i],
//                             style: TextStyleWrapper.textStyle400(
//                               fontSize: 14.px,
//                               color: _selectedTab == i
//                                   ? ColorWrapper.activeBackgroundColor
//                                   : ColorWrapper.onLayerTertiary,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         )
//       ],
//     );
//   }
// }

// class TabContent extends StatelessWidget {
//   final String title;
//   final String? subTitle;
//   final Widget? content;

//   const TabContent({
//     super.key,
//     required this.title,
//     this.subTitle,
//     this.content,
//   }) : assert(
//           content != null || subTitle != null,
//           'Either content must be provided or subTitle must not be null',
//         );

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       key: key,
//       margin: const EdgeInsets.only(bottom: 48),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: TextStyleWrapper.textStyle600(
//               fontSize: 16.px,
//             ),
//           ),
//           const SizedBox(height: 18),
//           Gap(8.px),
//           content ??
//               Text(
//                 subTitle ?? "",
//                 style: TextStyleWrapper.textStyle400(
//                   fontSize: 14.px,
//                   color: ColorWrapper.onLayerSecondary,
//                 ),
//                 softWrap: true,
//                 overflow: TextOverflow.visible,
//               ),
//         ],
//       ),
//     );
//   }
// }

class FAQContentWithTabs extends StatefulWidget {
  const FAQContentWithTabs({super.key});

  @override
  State<FAQContentWithTabs> createState() => _FAQContentWithTabsState();
}

class _FAQContentWithTabsState extends State<FAQContentWithTabs> {
  final ScrollController _scrollController = ScrollController();

  // GlobalKeys used for scroll anchoring
  final List<GlobalKey> _sectionKeys = List.generate(6, (_) => GlobalKey());

  // Widget keys for uniqueness
  final List<Key> _widgetKeys =
      List.generate(6, (i) => ValueKey('tabcontent_$i'));

  int _selectedTab = 0;

  final List<String> sectionTitles = [
    "About Dashboard",
    "Managing the Channel Executives",
    "ATMs and Banks",
    "Tracking & Managing Tickets",
    "Reports",
    "Tracking Leaderboards"
  ];

  final List<List<Map<String, String>>> faqContentData = [
    [
      {
        "title": "How to use my dashboard?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "Why can’t I see certain ATM sites?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How to reassign tasks when an agent is unavailable?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How do I generate reports?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "TOTP setup and common issues",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
    ],
    [
      {
        "title": "How to use my dashboard?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What could be the reasons for not being able to access certain ATM locations?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What’s the process for reallocating tasks when a channel executive is unavailable?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "What methods can I use to generate reports?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How do I configure TOTP and resolve common issues?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
    ],
    [
      {
        "title": "How to use my dashboard?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What could be the reasons for not being able to access certain ATM locations?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What’s the process for reallocating tasks when a channel executive is unavailable?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "What methods can I use to generate reports?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How do I configure TOTP and resolve common issues?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
    ],
    [
      {
        "title": "How to use my dashboard?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What could be the reasons for not being able to access certain ATM locations?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What’s the process for reallocating tasks when a channel executive is unavailable?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "What methods can I use to generate reports?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How do I configure TOTP and resolve common issues?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
    ],
    [
      {
        "title": "How to use my dashboard?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What could be the reasons for not being able to access certain ATM locations?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What’s the process for reallocating tasks when a channel executive is unavailable?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "What methods can I use to generate reports?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How do I configure TOTP and resolve common issues?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
    ],
    [
      {
        "title": "What are the steps to manage my executive tasks effectively?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What could be the reasons for not being able to access certain ATM locations?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title":
            "What’s the process for reallocating tasks when a channel executive is unavailable?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "What methods can I use to generate reports?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
      {
        "title": "How do I configure TOTP and resolve common issues?",
        "subtitle":
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable.",
      },
    ],
  ];

  void _scrollToSection(int i) {
    final keyContext = _sectionKeys[i].currentContext;
    if (keyContext != null) {
      Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onScroll() {
    double minOffset = double.infinity;
    int currentSection = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final keyContext = _sectionKeys[i].currentContext;
      if (keyContext != null) {
        final box = keyContext.findRenderObject() as RenderBox;
        final offset = box.localToGlobal(Offset.zero,
            ancestor: context.findRenderObject());
        if (offset.dy.abs() < minOffset) {
          minOffset = offset.dy.abs();
          currentSection = i;
        }
      }
    }
    if (_selectedTab != currentSection) {
      setState(() => _selectedTab = currentSection);
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.only(right: 48.0, bottom: 100.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                sectionTitles.length,
                (i) => TabContent(
                  key: _widgetKeys[i], // unique widget key for Flutter
                  scrollKey: _sectionKeys[i], // key for scroll anchoring
                  title: sectionTitles[i],
                  content: FAQExpansionTiles(faqData: faqContentData[i]),
                  // content omitted for brevity
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 308.px,
          padding: const EdgeInsets.only(top: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("On This Page",
                  style: TextStyleWrapper.textStyle600(fontSize: 16.px)),
              Gap(2.px),
              ...List.generate(
                sectionTitles.length,
                (i) => GestureDetector(
                  onTap: () => _scrollToSection(i),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: _selectedTab == i
                              ? ColorWrapper.layerSecondary
                              : ColorWrapper.borderDefault,
                          width: 1.0,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Gap(4.px),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 4.px, horizontal: 6.px),
                          child: Text(
                            sectionTitles[i],
                            style: TextStyleWrapper.textStyle400(
                              fontSize: 14.px,
                              color: _selectedTab == i
                                  ? ColorWrapper.activeBackgroundColor
                                  : ColorWrapper.onLayerTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}

class TabContent extends StatelessWidget {
  final Key scrollKey;
  final String title;
  final String? subTitle;
  final Widget? content;

  const TabContent({
    super.key,
    required this.scrollKey,
    required this.title,
    this.subTitle,
    this.content,
  }) : assert(content != null || subTitle != null);

  @override
  Widget build(BuildContext context) {
    return Container(
      key: scrollKey,
      margin: const EdgeInsets.only(bottom: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyleWrapper.textStyle600(fontSize: 16.px)),
          Gap(8.px),
          content ??
              Text(
                subTitle ?? "",
                style: TextStyleWrapper.textStyle400(
                    fontSize: 14.px, color: ColorWrapper.onLayerSecondary),
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
        ],
      ),
    );
  }
}

class FAQExpansionTiles extends StatefulWidget {
  final List<Map<String, String>> faqData;

  const FAQExpansionTiles({super.key, required this.faqData});

  @override
  State<FAQExpansionTiles> createState() => _FAQExpansionTilesState();
}

class _FAQExpansionTilesState extends State<FAQExpansionTiles> {
  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 955,
      // margin: const EdgeInsets.only(top: 28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListView.builder(
        itemCount: widget.faqData.length,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, i) {
          final isExpanded = expandedIndex == i;
          final item = widget.faqData[i];
          final lastIndex = widget.faqData.length - 1;
          return Container(
            decoration: BoxDecoration(
                color: isExpanded ? const Color(0xFFFAFAFA) : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: i == 0 ? const Radius.circular(8) : Radius.zero,
                  topRight: i == 0 ? const Radius.circular(8) : Radius.zero,
                  bottomLeft:
                      i == lastIndex ? const Radius.circular(8) : Radius.zero,
                  bottomRight:
                      i == lastIndex ? const Radius.circular(8) : Radius.zero,
                )
                ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () {
                  setState(() {
                    expandedIndex = (isExpanded ? null : i);
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title Row
                      Row(
                        children: [
                          Text(
                            "${i + 1}.  ",
                            style: TextStyleWrapper.textStyle600(
                              fontSize: 14,
                              height: 18 / 14,
                              letterSpacing: -0.08,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              item['title'] ?? '',
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                height: 18 / 14,
                                letterSpacing: -0.08,
                              ),
                            ),
                          ),
                          Icon(
                            isExpanded ? Icons.expand_less : Icons.expand_more,
                            color: ColorWrapper.greyColor,
                          ),
                        ],
                      ),
                      if (isExpanded) ...[
                        const SizedBox(height: 12),
                        Text(
                          item['subtitle'] ?? '',
                          style: TextStyleWrapper.textStyle400(
                            fontSize: 14,
                            height: 22 / 14,
                            letterSpacing: -0.08,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
