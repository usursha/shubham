import 'package:flutter/material.dart';

extension SizedBoxExtension on SizedBox {
  SizedBox addWidth(double width) {
    return SizedBox(
      width: this.width ?? -1.0 + width,
      height: this.height,
      child: this.child,
    );
  }

  SizedBox addHeight(double height) {
    return SizedBox(
      width: this.width,
      height: this.height ?? -1.0 + height,
      child: this.child,
    );
  }
}
