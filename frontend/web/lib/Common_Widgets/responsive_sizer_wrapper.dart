import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';

class ResponsiveSizerWrapper extends StatelessWidget {
  final Widget child;
  ResponsiveSizerWrapper({super.key, required this.child});

  ///ScrollController for homePage
  final ScrollController _scrollController =
      ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (c, s, t) {
          return RawScrollbar(
            thumbVisibility: true,
            controller: _scrollController,
            thumbColor: Colors.grey[800],
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: child,
              ),
            ),
          );
        });
  }
}
