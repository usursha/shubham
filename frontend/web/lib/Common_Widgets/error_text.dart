import 'package:flutter/material.dart';

class ErrorText extends StatelessWidget {
  final String error;
  final IconData? icon;
  final MaterialStateProperty<Decoration>? shape;
  final MaterialStateProperty<EdgeInsets>? padding;
  final MaterialStateProperty<double>? spacing;
  final MaterialStateProperty<TextStyle>? textStyle;
  final MaterialStateProperty<Color>? iconColor;

  const ErrorText(
      {super.key,
      required this.error,
      this.icon,
      this.shape,
      this.textStyle,
      this.iconColor,
      this.padding,
      this.spacing});

  @override
  Widget build(BuildContext context) {
    Color? icnColor = iconColor?.resolve(<MaterialState>{});

    TextStyle? txtStyle = textStyle?.resolve(<MaterialState>{});

    EdgeInsets? padd = padding?.resolve(<MaterialState>{});

    double? spcing = spacing?.resolve(<MaterialState>{});

    Decoration? shp = shape?.resolve(<MaterialState>{});

    return Container(
      padding: padd,
      decoration: shp,
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(right: spcing ?? 0.0),
            child: Icon(icon, color: icnColor, size: 18),
          ),
          Flexible(child: Text(error, maxLines: 2, style: txtStyle))
        ],
      ),
    );
  }
}
