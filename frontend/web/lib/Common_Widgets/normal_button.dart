import 'package:flutter/material.dart';

class NormalButton extends StatelessWidget {
  final String text;

  final MaterialStateProperty<Color>? backgroundColor;
  final MaterialStateProperty<Color>? foregroundColor;
  final MaterialStateProperty<EdgeInsets>? padding;
  final MaterialStateProperty<double>? elevation;
  final MaterialStateProperty<OutlinedBorder>? shape;
  final MaterialStateProperty<TextStyle>? textStyle;

  final VoidCallback? onPressed;

  const NormalButton(
      {super.key,
      required this.text,
      this.backgroundColor,
      this.foregroundColor,
      this.elevation,
      this.textStyle,
      this.padding,
      this.shape,
      this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
            padding: padding,
            elevation: elevation,
            shape: shape,
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            textStyle: textStyle),
        child: Text(text));
  }
}
