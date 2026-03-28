import 'package:ceworkflow/app/utils/colors.dart';
import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  Widget child;
  CardWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
          color: CeColors.cardColor
      ),
      child: child,
    );
  }
}
