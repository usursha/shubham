import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomNavigationBarViewModel extends ChangeNotifier {
int selectedIndex = 0;}

final bottomNavigationBarViewModelProvider = ChangeNotifierProvider<BottomNavigationBarViewModel>((ref) {
  return BottomNavigationBarViewModel();
});
