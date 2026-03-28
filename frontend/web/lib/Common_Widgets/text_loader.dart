import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Utils/Constants/colors.dart';

class TextLoaderWidget extends StatelessWidget {
  const TextLoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppColor.redColor,
          ),
          const SizedBox(
            width: 10,
          ),
          Text("Please wait while fetching data...")
        ],
      ),
    );
  }
}
