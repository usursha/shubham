
import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {

  final String title;
  final String? subtitle;

  const TitleText({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style:const TextStyle(
              color: Color(0xff2d2d2d),
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.4,
            )),
        if (subtitle case var val?)
        Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: Text(val,
              style: TextStyle(
                color: Color(0xff737373),
                fontSize: 15,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.4,
              )),
        ),
      ],
    );
  }
}
