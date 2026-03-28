import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:ops360/View/CM/View/Screens/Home/Responsive/home_screen_desktop.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../../../../app/feature/dashbboard/presentation/pages/dashboard_page.dart';

@RoutePage(name: 'DashboardRoute')
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (BuildContext context) => Container(color: Colors.white, child: Text("comming soon")),
      tablet: (BuildContext context) => DashboardPage(),
      desktop: (BuildContext context) => DashboardPage(),
    );
  }
}
