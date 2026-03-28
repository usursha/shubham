import 'package:flutter/material.dart';

class TableRowModel {
  final double? height;
  final double width;
  final Color? backgroundColor;
  final Widget? child;
  final EdgeInsets? padding;
  // final String title;

  TableRowModel({
    this.height = 60,
    required this.width,
    this.backgroundColor,
    this.padding,
    this.child,
  });
}
