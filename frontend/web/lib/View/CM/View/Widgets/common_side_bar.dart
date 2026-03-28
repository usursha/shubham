// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ops360/Common_Widgets/bottom.dart';
// import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
// import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';
//
// class CommonSidebarScreen extends ConsumerStatefulWidget {
//   CommonSidebarScreen(this.body, {super.key});
//
//   Widget body;
//
//   @override
//   _CommonSidebarScreenState createState() => _CommonSidebarScreenState();
// }
//
// class _CommonSidebarScreenState extends ConsumerState<CommonSidebarScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF2F2F2),
//       body: Column(
//         children: [
//           Expanded(
//             child: Stack(
//               children: [
//                 Column(
//                   children: [
//                     Expanded(
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           SizedBox(
//                             width: ref.watch(sideBarController).isExpanded
//                                 ? 230
//                                 : 72,
//                           ),
//                           Expanded(
//                             child: Container(
//                                 color: const Color(0xffF2F2F2),
//                                 child: Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     const SizedBox(
//                                       width: 50,
//                                     ),
//                                     Expanded(
//                                       child: widget.body,
//                                     ),
//                                     const SizedBox(
//                                       width: 50,
//                                     ),
//                                   ],
//                                 )),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const CMSideBarWidget(),
//                 // Container(
//                 //   color: Colors.white,
//                 //   child: Column(
//                 //     children: [Expanded(child: Text("asdf"))],
//                 //   ),
//                 // ),
//               ],
//             ),
//           ),
//           const BottomWidget(),
//         ],
//       ),
//     );
//   }
// }
