// import 'package:ceworkflow/app/config/consts_strings.dart';
// import 'package:ceworkflow/app/data/local/shared_preference.dart';
// import 'package:ceworkflow/app/feature/login/presentation/pages/login_page.dart';
// import 'package:ceworkflow/app/view/screens/Dashboard/dashboard.dart';
// import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
// import 'package:ceworkflow/packages/login_toolkit/ui/language_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// class AuthScreen extends ConsumerStatefulWidget {
//   const AuthScreen({super.key});
//
//   @override
//   _AuthScreenState createState() => _AuthScreenState();
// }
//
// class _AuthScreenState extends ConsumerState<AuthScreen> {
//   bool isLanguageSelected = false;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getData();
//   }
//
//   getData() async {
//     isLanguageSelected = await SharedPrefUtils.getBool(CommonStrings.languageSelected) ?? false;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     //ref.read(homeScreenController).controllerTabHome = 0;
//
//     return ref.watch(appInitController).isloggedIn!
//         ? isLanguageSelected
//             ? Dashboard()
//             : ref.watch(appInitController).isFirstTime!
//                 ? LanguageScreen()
//                 : Dashboard()
//         : LoginPage();
//     // LoginScreen(
//     //   callbackLogin: (val) {
//     //
//     //     if (val.keys.first == 'false') {
//     //     } else {
//     //       // ref.read(homeScreenController).getHomeScreen(ref);
//     //       ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
//     //       ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
//     //       ref.watch(profileController).selectedImage = "";
//     //       ref.watch(profileController).notifyListeners();
//     //       ref.read(appInitController).updateLogin(true, ref);
//     //       ref.read(appInitController).notifyListeners();
//     //     }
//     //   },
//     // );
//   }
// }
//
// //
// // class AuthScreen extends ConsumerWidget {
// //   const AuthScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     // ref.read(bottomNavigationBarViewModelProvider).selectedIndex = 0;
// //     ref.read(homeScreenController).controllerTabHome = 0;
// //
// //     return ref.watch(appInitController).isloggedIn!
// //         ? ref.watch(appInitController).isFirstTime!
// //             ? LanguageScreen()
// //             : Dashboard()
// //         : LoginScreen(
// //             callbackLogin: (val) {
// //
// //               if (val.keys.first == 'false') {
// //               } else {
// //                 // ref.read(homeScreenController).getHomeScreen(ref);
// //                 ref.read(appInitController).updateLogin(true, ref);
// //                 ref.read(appInitController).notifyListeners();
// //               }
// //             },
// //           );
// //   }
// // }
