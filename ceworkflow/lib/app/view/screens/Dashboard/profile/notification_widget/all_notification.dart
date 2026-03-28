import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllNotificationWidget extends StatefulWidget {
  const AllNotificationWidget({super.key});

  @override
  State<AllNotificationWidget> createState() => _AllNotificationWidgetState();
}

class _AllNotificationWidgetState extends State<AllNotificationWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: NoDataFoundWidget(),
      // child: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   mainAxisAlignment: MainAxisAlignment.start,
      //   children: [
      //     Text(
      //       'Today',
      //       style: GoogleFonts.lato(
      //         textStyle: const TextStyle(
      //           fontSize: 17,
      //           fontWeight: AppSize.fw600,
      //           color: Color(0XFF2D2D2D),
      //         ),
      //       ),
      //     ),
      //     SizedBox(
      //       height: 10,
      //     ),
      //     ListView.builder(
      //         shrinkWrap: true,
      //         physics: NeverScrollableScrollPhysics(),
      //         itemCount: 10,
      //         itemBuilder: (BuildContext context, int index) {
      //           return Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             mainAxisAlignment: MainAxisAlignment.start,
      //             children: [
      //               Text(
      //                 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec suscipit quam',
      //                 style: GoogleFonts.lato(
      //                   textStyle: const TextStyle(
      //                     fontSize: 13,
      //                     fontWeight: AppSize.fw600,
      //                     color: Color(0XFF2D2D2D),
      //                   ),
      //                 ),
      //               ),
      //               SizedBox(
      //                 height: 5,
      //               ),
      //               Text(
      //                 'March 11, 2024 at 9:30 AM',
      //                 style: GoogleFonts.lato(
      //                   textStyle: const TextStyle(
      //                     fontSize: 12,
      //                     fontWeight: AppSize.fw500,
      //                     color: Color(0XFF737373),
      //                   ),
      //                 ),
      //               ),
      //               SizedBox(
      //                 height: 5,
      //               ),
      //               Divider(),
      //               SizedBox(
      //                 height: 10,
      //               ),
      //             ],
      //           );
      //         }),
      //   ],
      // ),
    );
  }
}
