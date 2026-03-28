import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class TOTPField extends StatefulWidget {
  final int length;
  final String label;
  final Function(String)? onChanged; // Callback for full OTP text
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Color borderColor;

  const TOTPField({
    super.key,
    this.length = 6,
    this.label = "TOTP",
    this.onChanged,
    this.keyboardType = TextInputType.number,
    this.inputFormatters,
    this.borderColor = ColorWrapper.borderDefault,
  });

  @override
  State<TOTPField> createState() => _TOTPFieldState();
}

class _TOTPFieldState extends State<TOTPField> {
  late List<TextEditingController> controllers;
  late List<FocusNode> textFieldNodes;
  late List<FocusNode> focusNodes;
  late List<String> values;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(widget.length, (_) => TextEditingController());
    textFieldNodes = List.generate(widget.length, (_) => FocusNode());
    focusNodes = List.generate(widget.length, (_) => FocusNode());
    values = List.generate(widget.length, (_) => "");
  }

  @override
  void dispose() {
    for (var c in controllers) c.dispose();
    for (var fn in textFieldNodes) fn.dispose();
    for (var fn in focusNodes) fn.dispose();
    super.dispose();
  }

  Widget _otpBox(int i) {
    return Container(
      width: 51,
      height: 42,
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(8),
      //   border: Border.all(color: Colors.grey, width: 1),
      // ),
      margin: EdgeInsets.only(right: i < widget.length - 1 ? 8 : 0),
      child: Focus(
        focusNode: focusNodes[i],
        onKeyEvent: (node, event) {
          if (event.logicalKey == LogicalKeyboardKey.backspace &&
              event is KeyDownEvent &&
              values[i].isEmpty &&
              i > 0) {
            textFieldNodes[i - 1].requestFocus();
            controllers[i - 1].text = '';
            setState(() => values[i - 1] = '');
            _notifyOtpChanged();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Center(
          child: TextField(
            controller: controllers[i],
            focusNode: textFieldNodes[i],
            maxLength: 1,
            textAlign: TextAlign.center,
            cursorHeight: 14.px,
            style: TextStyleWrapper.textStyle400(
              fontSize: 14,
              height: 18 / 14,
              letterSpacing: -0.08,
            ).copyWith(color: Colors.grey[800]),
            decoration: InputDecoration(
              counterText: "",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(color: widget.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(color: widget.borderColor),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: ColorWrapper.borderDanger),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(color: widget.borderColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: ColorWrapper.borderDanger),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(color: widget.borderColor),
              ),
              hintText: '-',
              hintStyle: TextStyleWrapper.textStyle400(
                color: ColorWrapper.searchBarHintTextColor,
                fontSize: 14,
              ),
              contentPadding: EdgeInsets.zero,
            ),
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            // obscureText: true,
            // obscuringCharacter: "-",
            onChanged: (val) {
              setState(() => values[i] = val);
              _notifyOtpChanged();
              if (val.isNotEmpty && i < widget.length - 1) {
                textFieldNodes[i + 1].requestFocus();
              }
            },
            onTap: () {
              controllers[i].selection = TextSelection(
                baseOffset: 0,
                extentOffset: controllers[i].text.length,
              );
            },
          ),
        ),
      ),
    );
  }

  void _notifyOtpChanged() {
    if (widget.onChanged != null) {
      widget.onChanged!(values.join());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 346,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            maxLines: 5,
            style: TextStyleWrapper.textStyle400(
                fontSize: 14, color: ColorWrapper.controlHeadingTextColor),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (int i = 0; i < widget.length; i++) _otpBox(i),
            ],
          ),
        ],
      ),
    );
  }
}
