import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GridListWidget extends StatelessWidget {
  final bool isGridview;
  final Function() onChange;
  const GridListWidget(
      {super.key, required this.isGridview, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ColorWrapper.borderDefault)),
      child: Row(
        children: [
          GestureDetector(
            onTap: onChange,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                  border: Border(
                      right: BorderSide(color: ColorWrapper.borderDefault))),
              child: SvgPicture.asset(
                "assets/images/list_view_icon.svg",
                color: isGridview
                    ? const Color(0xFFD9D9D9)
                    : ColorWrapper.hitachiRed,
              ),
            ),
          ),
          GestureDetector(
            onTap: onChange,
            child: Container(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(
                "assets/images/grid_view_icon.svg",
                color: !isGridview
                    ? const Color(0xFFD9D9D9)
                    : ColorWrapper.hitachiRed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
