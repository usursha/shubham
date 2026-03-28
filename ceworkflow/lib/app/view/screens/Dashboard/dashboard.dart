// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/assigned_atm_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/create_task/create_task.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/home_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/profile.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/search/search.dart';
import 'package:ceworkflow/app/view/shared/bottomNavigationBar.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/token_sampati_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> {
  @override
  void initState() {
    super.initState();

    init();
  }

  init() async {
    await SharedPrefUtils.saveBool('showTravelPopup', true);

    String userName = await SharedPrefUtils.getString('username') ?? "";
    bool? s = await SharedPrefUtils.getBool('showTravelPopup');
    // await TokenSampatiController().fetchLoginData(userName ?? '');
    // await ChangeNotifierProvider<TargetedMtdCardSampatiController>((ref) {
    //   return TargetedMtdCardSampatiController(ref).getSampatiDashboard(userName ?? '');
    // });
    // ref
    //     .read(targetedMtdCardSampatiController)
    //     .getSampatiDashboard(userName ?? ''); // kundan.kumar

  }

  @override
  void dispose() {
    super.dispose();
  }

  List<Widget> drawerList = [
    HomeScreen(),
    AssignedAtmScreen(),
    CreateTaskScreen(),
    SearchScreen(),
    ProfileScreen()
  ];

  Future<bool> _onWillPop() async {
    if(ref.watch(bottomNavigationBarViewModelProvider).selectedIndex != 0)
    {
      ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
      setState(() {});
      return false;
    }else{
      showDialog(
        context: context,
        builder: (context) => new AlertDialog(
          title: new Text('Are you sure?'),
          content: new Text('Do you want to exit an App'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: new Text('No'),
            ),
            TextButton(
              onPressed: () => SystemNavigator.pop(),
              child: new Text('Yes'),
            ),
          ],
        ),
      );
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop:false,
      onPopInvoked: (bool didPop) async{
        if(ref.watch(bottomNavigationBarViewModelProvider).selectedIndex != 0)
        {
          ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
          setState(() {});
          return Future.value(false);
        }else{
          showDialog(
            context: context,
            builder: (context) => new AlertDialog(
              title: new Text('Are you sure?'),
              content: new Text('Do you want to exit an App'),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: new Text('No'),
                ),
                TextButton(
                  onPressed: () => SystemNavigator.pop(),
                  child: new Text('Yes'),
                ),
              ],
            ),
          );
        }
        // return Future.value(true);
      },
      child: ResponsiveSizer(
          context: context,
          builder: (context, orientation, screenType) {
          return Scaffold(
            body: Container(
              color: Colors.white,
              child: SafeArea(
                child: drawerList[
                ref.watch(bottomNavigationBarViewModelProvider).selectedIndex],
              ),
            ),
            bottomNavigationBar: CustomeBottomNavigationBar(),
          );
        }
      ),
    );
    return new NavigatorPopHandler(
      onPop: () async {
        if(ref.watch(bottomNavigationBarViewModelProvider).selectedIndex != 0)
        {
          ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
          setState(() {});
        }else {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          // here you can also do something like:
          return await showDialog(
            context: context,
            builder: (context) => new AlertDialog(
              title: new Text('Are you sure?'),
              content: new Text('Do you want to exit an App'),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: new Text('No'),
                ),
                TextButton(
                  onPressed: () => SystemNavigator.pop(),
                  child: new Text('Yes'),
                ),
              ],
            ),
          );
        }

      },
      child: Navigator(
        onGenerateRoute: (_) => MaterialPageRoute(
          builder: (_) => PopScope(
            canPop: false,
            child: Scaffold(
              body: drawerList[
              ref.watch(bottomNavigationBarViewModelProvider).selectedIndex],
              bottomNavigationBar: CustomeBottomNavigationBar(),
            ),
          ),
        ),
      ),

    );
  }
}
