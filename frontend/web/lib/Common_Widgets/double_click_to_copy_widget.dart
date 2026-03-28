import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DoubleClickToCopyWidget extends StatelessWidget {
  final Widget child;
  final String clipboardData;
  final bool enabled;

  const DoubleClickToCopyWidget(
      {super.key,
      required this.child,
      required this.clipboardData,
      this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onDoubleTap: !enabled
          ? null
          : () {
              Clipboard.setData(ClipboardData(
                  text: clipboardData.isEmpty ? '' : clipboardData));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Copied to clipboard')),
              );
            },
      child: child,
    );
  }
}
