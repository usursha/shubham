import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../models/telemetry/telemetry_model.dart';

class CustomeBottomNavigationBar extends ConsumerWidget {
  const CustomeBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 40,
      child: BottomNavigationBar(
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 0,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SvgPicture.asset(ref.read(bottomNavigationBarViewModelProvider).selectedIndex == 0 ?  "assets/images/home/home_fill_icon.svg" : "assets/images/home/home_icon.svg"),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(ref.read(bottomNavigationBarViewModelProvider).selectedIndex == 1 ?  "assets/images/home/atm_list_fill_icon.svg" : "assets/images/home/atm_list_icon.svg"),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(ref.read(bottomNavigationBarViewModelProvider).selectedIndex == 2 ?  "assets/images/home/add_fill_icon.svg" : "assets/images/home/add_icon.svg"),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(ref.read(bottomNavigationBarViewModelProvider).selectedIndex == 3 ?  "assets/images/home/search_fill_icon.svg" : "assets/images/home/search_icon.svg"),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(ref.read(bottomNavigationBarViewModelProvider).selectedIndex == 4 ?  "assets/images/home/profile_fill_icon.svg" : "assets/images/home/profile_icon.svg"),
              label: '',
            ),
          ],
          currentIndex:
              ref.read(bottomNavigationBarViewModelProvider).selectedIndex,
          selectedItemColor: AppColor.redColor,
          iconSize: 40,
          onTap: (index) {
            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                screen: "Bottom navigation bar",
                action: ref.watch(telemetryServiceController).bottomNavigationBarClicked(value: index)
            ));
            ref.read(bottomNavigationBarViewModelProvider).selectedIndex = index;
            ref.read(bottomNavigationBarViewModelProvider).notifyListeners();
            ref.read(homeScreenController).controllerTabHome = 0;
            ref.read(homeScreenController).notifyListeners();
          },
          elevation: 5),
    );
  }
}
