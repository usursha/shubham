import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:ops360/Common_Widgets/loaders.dart';

class LoaderDropdownWidget extends StatelessWidget {
  final double width;
  final String title;
  final String hintText;
  const LoaderDropdownWidget(
      {super.key,
      required this.width,
      required this.title,
      required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyleWrapper.textStyle400(
              fontSize: 14, color: ColorWrapper.onLayerSecondary),
        ),
        Container(
          width: width,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
              border: Border.all(color: ColorWrapper.borderDefault)),
          child: Row(
            children: [
              Expanded(
                  child: Text(
                hintText,
                maxLines: 1,
                style: TextStyleWrapper.textStyle400(
                    color: ColorWrapper.onLayerTertiary, fontSize: 14),
              )),
              const SmallCircularLoader()
            ],
          ),
        ),
      ],
    );
  }
}
