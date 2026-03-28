import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class TeamLeaderboardTableFooter extends StatelessWidget {
  final String results;
  const TeamLeaderboardTableFooter({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            decoration: const BoxDecoration(
                color: ColorWrapper.layerLevel1, border: Border(top: BorderSide(color: ColorWrapper.borderDefault))),
            padding: const EdgeInsets.all(16),
            child: Text.rich(TextSpan(children: [
              TextSpan(
                  text: 'Results : ',
                  style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
              TextSpan(
                  text: results.nullOrEmptyToNA,
                  style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
            ])),
          ),
        ),
      ],
    );
  }
}
