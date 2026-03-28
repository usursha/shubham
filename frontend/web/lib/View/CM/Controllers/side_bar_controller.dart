import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SideBarController extends ChangeNotifier {
  int openIndex = 0; //dont set it to 0
  int expOpen = 0;

  bool isExpanded = false;
  bool showMenu = false;
}

final sideBarController = ChangeNotifierProvider<SideBarController>((ref) {
  return SideBarController();
});

class CDM {
  //complex drawer menu
  final Widget icon;
  final String title;
  final int idx;

  final List<CDM> submenus;

  CDM(this.icon, this.title, this.submenus, this.idx);
}
