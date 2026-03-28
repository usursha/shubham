import 'package:flutter/material.dart';

class AppParentWidget extends StatelessWidget {
  const AppParentWidget(
      {super.key,
      this.safeAreaTop,
      this.appBar,
      this.height,
      this.width,
      this.resizeToAvoidBottomInset,
      this.bgColor,
      this.child,
      this.boxDecoration,
      this.padding,
      this.margin});

  final double? height, width;
  final bool? safeAreaTop, resizeToAvoidBottomInset;
  final PreferredSizeWidget? appBar;
  final Color? bgColor;
  final Widget? child;
  final Decoration? boxDecoration;
  final EdgeInsetsGeometry? padding, margin;

  @override
  Widget build(BuildContext context) => SafeArea(
        top: safeAreaTop ?? false,
        child: Scaffold(
          appBar: appBar,
          backgroundColor: bgColor,
          resizeToAvoidBottomInset: resizeToAvoidBottomInset,
          body: Container(
            height: height,
            width: width,
            alignment: Alignment.center,
            padding: padding,
            margin: margin,
            decoration: boxDecoration,
            child: child,
          ),
        ),
      );
}
