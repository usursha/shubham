// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:ops360/Common_Widgets/flat_filled_button.dart';
// import 'package:ops360/Common_Widgets/outlined_password_text_field.dart';
// import 'package:ops360/Utils/Constants/colors.dart';
// import 'package:ops360/View/Auth/commons/title_text.dart';
//
// class UpdatePasswordContent extends ConsumerStatefulWidget {
//   const UpdatePasswordContent({super.key});
//
//   @override
//   ConsumerState<UpdatePasswordContent> createState() =>
//       _UpdatePasswordContentState();
// }
//
// class _UpdatePasswordContentState extends ConsumerState<UpdatePasswordContent> {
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
//                               title: 'Create a new password',
//                               subtitle:
//                                   'Your new password must be different from previous ones'),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 21),
//                     OutlinedPasswordTextField(
//                       label: 'Old Password',
//                       hint: 'Enter old password here',
//                       prefixIcon: Icon(
//                         Icons.account_circle_outlined,
//                         color: Color(0xff737373),
//                         size: 21,
//                       ),
//                     ),
//                     const SizedBox(height: 21),
//                     OutlinedPasswordTextField(
//                       label: 'New Password',
//                       hint: 'Enter new password here',
//                       prefixIcon: Icon(
//                         Icons.key,
//                         color: Color(0xff737373),
//                         size: 21,
//                       ),
//                     ),
//                     const SizedBox(height: 21),
//                     OutlinedPasswordTextField(
//                       label: 'Confirm Password',
//                       hint: 'Enter new password again',
//                       prefixIcon: Icon(
//                         Icons.key,
//                         color: Color(0xff737373),
//                         size: 21,
//                       ),
//                     ),
//                     const SizedBox(height: 21),
//                     Text(
//                         '*Your password must be of minimum 8 characters and include at least one uppercase letter, one lowercase letter, one number and one special character. Please note that passwords are case sensitive.',
//                         style: GoogleFonts.lato(
//                             textStyle: const TextStyle(
//                                 color: AppColor.greyLightColor,
//                                 fontStyle: FontStyle.italic))),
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
