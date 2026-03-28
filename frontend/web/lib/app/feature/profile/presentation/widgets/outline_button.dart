import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/enums/button_height.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:flutter_svg/svg.dart';

class EditPictureOutlineButton extends StatelessWidget {
  final String text;
  final Color buttonColor;
  final String leadingIcon;
  final String trailingIcon;
  final Function() onTap;
  final double width;
  final bool isDisable;
  final ButtonHeight buttonHeight;
  final Color? textColor;
  final Color? iconColor;
  final Color borderColor;
  final Color hoverColor;
  final Color focusColor;
  final Color splashColor;
  final bool isLoading;
  final Color loaderColor;
  const EditPictureOutlineButton(
      {super.key,
      required this.text,
      required this.onTap,
      this.buttonColor = ColorWrapper.whiteColor,
      this.hoverColor = ColorWrapper.buttonsPrimary,
      this.focusColor = ColorWrapper.buttonFocused,
      this.splashColor = ColorWrapper.buttonPressed,
      this.borderColor = ColorWrapper.borderDefault,
      this.loaderColor = ColorWrapper.whiteColor,
      this.iconColor = ColorWrapper.blackColor,
      this.isLoading = false,
      this.width = 150,
      this.leadingIcon = "",
      this.trailingIcon = "",
      this.isDisable = false,
      this.buttonHeight = ButtonHeight.medium,
      this.textColor});

  @override
  Widget build(BuildContext context) {
    double height = 40;
    double fontSize = 15;
    Color finalTextColor;
    if (buttonHeight == ButtonHeight.large) {
      height = 46;
      fontSize = 17;
    } else if (buttonHeight == ButtonHeight.small) {
      height = 34;
      fontSize = 14;
    }

    if (isDisable) {
      finalTextColor = ColorWrapper.buttonDisableText;
    } else if (textColor != null) {
      finalTextColor = textColor!;
    } else {
      finalTextColor = ColorWrapper.buttonsPrimary;
    }

    return InkWell(
      onTap: onTap,
      // hoverColor: hoverColor,
      // focusColor: focusColor,
      // splashColor: splashColor,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: buttonColor,
          border: Border.all(color: isDisable ? ColorWrapper.buttonDisable : borderColor),
          borderRadius: const BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        child: isLoading
            ? LoaderWrapper.circularLoader(loaderColor: loaderColor)
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  leadingIcon.isEmpty
                      ? const SizedBox()
                      : leadingIcon.contains(".svg")
                          ? Padding(
                              padding: const EdgeInsets.only(right: 7),
                              child: SvgPicture.asset(leadingIcon, height: 15, width: 15, color: isDisable ? ColorWrapper.buttonDisable : iconColor),
                            )
                          : Padding(
                              padding: const EdgeInsets.only(right: 7),
                              child: Image.asset(leadingIcon, width: 20, height: 20, color: isDisable ? ColorWrapper.buttonDisable : iconColor),
                            ),
                  Flexible(
                    child: Text(
                      text,
                      style: TextStyleWrapper.textStyle600(
                        fontSize: fontSize,
                        color: isDisable ? ColorWrapper.buttonDisable : finalTextColor,
                      ),
                    ),
                  ),
                  trailingIcon.isEmpty
                      ? const SizedBox()
                      : trailingIcon.contains(".svg")
                          ? Padding(
                              padding: const EdgeInsets.only(left: 7),
                              child: SvgPicture.asset(
                                trailingIcon,
                                height: 15,
                                width: 15,
                                color: iconColor,
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.only(left: 7),
                              child: Image.network(
                                trailingIcon,
                                width: 20,
                                height: 20,
                                color: iconColor,
                              ),
                            ),
                ],
              ),
      ),
    );
  }
}
