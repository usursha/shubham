import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';

Future<void> main() async {
  setUpLocator();
  FlavorConfig(
      flavor: Flavor.DEV,
      color: ColorWrapper.redColor,
      appVersion: "v1.0.51",
      values: FlavorValues(
        baseUrl: "https://ops360dev.hitachi-payments.com/ops/gateway",
      ));
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  bootstrap();
}

// Future<void> main() async {

//   runApp(EasyLocalization(
//     path: 'assets/translations',
//     supportedLocales: const [
//       Locale('en'),
//       Locale('hi'),
//     ],
//     fallbackLocale: Locale('en'),
//     child: const MyApp(),
//   ));
// }

// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
// @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       supportedLocales: context.supportedLocales,
//       localizationsDelegates: context.localizationDelegates,
//       locale: context.locale,
//       debugShowCheckedModeBanner: false,
//       home: Home(),
//     );
//   }
// }

// class Home extends StatelessWidget {
//   const Home({Key? key}) : super(key: key);
// @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('title'.tr()),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton(
//                   onPressed: () async {
//                     await context.setLocale(Locale('hi'));
//                   },
//                   child: Text("Turkish"),
//                 ),
//                 ElevatedButton(
//                   onPressed: () async {
//                     await context.setLocale(Locale('en'));
//                   },
//                   child: Text("English"),
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
