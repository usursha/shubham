import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class PasswordValidator extends StatelessWidget {
  final String password;
  const PasswordValidator({super.key, required this.password});

  bool _hasMinLength(String text) => text.length >= 8;
  bool _hasSpecialChar(String text) => RegExp(r'[!@#\$&*~]').hasMatch(text);
  bool _hasLowerCase(String text) => RegExp(r'[a-z]').hasMatch(text);
  bool _hasUpperCase(String text) => RegExp(r'[A-Z]').hasMatch(text);
  bool _hasNumber(String text) => RegExp(r'[0-9]').hasMatch(text);

  Widget _option({required String label, required bool valid}) {
    return Row(
      children: [
        Icon(
          valid ? Icons.check_circle : Icons.radio_button_unchecked,
          color: valid ? Colors.green : Colors.grey,
          size: 18,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyleWrapper.textStyle400(
            fontSize: 14,
            height: 18 / 14,
            letterSpacing: -0.08,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Container styling
    return SizedBox(
      width: 350.px,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your new password must have:',
            style: TextStyleWrapper.textStyle400(
              fontSize: 14,
              height: 18 / 14,
              letterSpacing: -0.08,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xffF4F4F4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              childAspectRatio: 4.5, // Adjust as needed for option layout
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _option(label: '8 Characters', valid: _hasMinLength(password)),
                _option(
                    label: '1 Special Character',
                    valid: _hasSpecialChar(password)),
                _option(
                    label: '1 Lower Case Letter',
                    valid: _hasLowerCase(password)),
                _option(
                    label: '1 Upper Case Letter',
                    valid: _hasUpperCase(password)),
                _option(label: '1 Number', valid: _hasNumber(password)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
