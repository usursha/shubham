// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../../../Utils/Constants/size.dart';
//
// class AppNavBarWidget extends StatefulWidget {
//   final double width;
//   const AppNavBarWidget({super.key, this.width = 72});
//
//   @override
//   State<AppNavBarWidget> createState() => _AppNavBarWidgetState();
// }
//
// class _AppNavBarWidgetState extends State<AppNavBarWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8),
//       alignment: Alignment.center,
//       height: MediaQuery.of(context).size.height,
//       width: widget.width,
//       decoration: const BoxDecoration(
//         color: Colors.black54,
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           ExpansionTile(
//             title: Text(
//               "All Tickets", //add count
//               style: GoogleFonts.lato(
//                 textStyle: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: AppSize.fw400,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//             children: [],
//           ),
//         ],
//       ),
//     );
//   }
// }
