import 'package:flutter/material.dart';

class TooltipWidget extends StatelessWidget {
  final Widget child;
  final String? message;
  final bool enabled;


  const TooltipWidget({super.key, required this.child, this.message, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return
      !enabled
          ? child
          : Tooltip(
              message: message ?? "double tap to copy",
              textAlign: TextAlign.right,
              preferBelow: false,
              excludeFromSemantics: false,
              verticalOffset: 10,
              child: child,
            );
  }
}
