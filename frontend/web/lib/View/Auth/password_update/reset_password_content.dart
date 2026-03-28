// import 'package:flutter/material.dart';
// import 'package:ops360/Common_Widgets/flat_filled_button.dart';
// import 'package:ops360/Common_Widgets/outlined_password_text_field.dart';
// import 'package:ops360/Utils/Constants/colors.dart';
// import 'package:ops360/View/Auth/commons/title_text.dart';
//
// class ResetPasswordContent extends StatefulWidget {
//   const ResetPasswordContent({super.key});
//
//   @override
//   State<ResetPasswordContent> createState() => _ResetPasswordContentState();
// }
//
// class _ResetPasswordContentState extends State<ResetPasswordContent> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       body: Center(
//         child: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//           child: Container(
//             constraints: const BoxConstraints(minWidth: 560, maxWidth: 560),
//             child: Card(
//               color: Colors.white,
//               surfaceTintColor: Colors.white,
//               elevation: 5.0,
//               shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(16))),
//               margin: const EdgeInsets.fromLTRB(16, 24, 16, 24),
//               child: Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Image.asset('', width: 150, height: 48,
//                         errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: AppColor.greyExtraLightColor,
//                         child: const SizedBox(
//                           width: 150,
//                           height: 48,
//                         ),
//                       );
//                     }),
//                     const SizedBox(height: 32),
//                     const Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Expanded(
//                           child: TitleText(
//                               title: 'Forgot Password ?',
//                               subtitle:
//                                   'Please provide the following information to receive information for resetting password'),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 21),
//                     OutlinedPasswordTextField(
//                       label: 'Employee Code',
//                       hint: 'Enter employee code',
//                       prefixIcon: Icon(
//                         Icons.account_circle_outlined,
//                         color: Color(0xff737373),
//                         size: 21,
//                       ),
//                     ),
//                     const SizedBox(height: 21),
//                     OutlinedPasswordTextField(
//                       label: 'Email',
//                       hint: 'Enter Email ID',
//                       prefixIcon: Icon(
//                         Icons.email_outlined,
//                         color: Color(0xff737373),
//                         size: 21,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Padding(
//                             padding: const EdgeInsets.only(top: 32.0),
//                             child: FlatFilledButton(
//                                 onPressed: () {}, text: 'Update Password'),
//                           ),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
