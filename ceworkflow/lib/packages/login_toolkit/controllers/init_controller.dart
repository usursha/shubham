
import 'package:ceworkflow/app/view/screens/SplashScreen/app_no_internet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InitController extends ChangeNotifier {
  bool isNetworkAvailable = true;

  final Ref ref;
  InitController(this.ref);
  checkInternet() async
  {
    isNetworkAvailable = await AppNoInternet().hasNetwork();
    notifyListeners();
  }
}

final initController = ChangeNotifierProvider<InitController>((ref) {
  return InitController(ref);
});
