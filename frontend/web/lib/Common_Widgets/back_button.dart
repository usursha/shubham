import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';

class CustomBackButton extends StatelessWidget {
  final BuildContext buildContext;
  final GestureTapCallback? onTap;
  const CustomBackButton({required this.buildContext, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      // ??
      // () {
      //   // var breadcrumbs = context.routeData.breadcrumbs;
      //   // var prevPath = breadcrumbs.elementAt(breadcrumbs.length - 2).path;
      //   // context.router.navigatePath(prevPath);
      //
      //   context.router.removeLast();
      //   buildContext.router.maybePop();
      //   // print("on Back Button press - last route path");
      //   // print(prevPath);
      // },
      child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 3.0, offset: const Offset(0.0, 1.0)),
            ],
            borderRadius: const BorderRadius.all(
              Radius.circular(60),
            ),
          ),
          child: const Padding(
            padding: EdgeInsets.all(5.0),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 14,
              color: ColorWrapper.primaryColor,
            ),
          )),
    );
  }
}
