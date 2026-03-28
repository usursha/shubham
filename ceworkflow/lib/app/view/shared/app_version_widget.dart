import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppVersionWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, ref) {
    final vc = ref.watch(appInitController);
    return SizedBox();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'app version : v${vc.version}',
          style: TextStyleWrapper.textStyle200(),
        ),
      ],
    );
  }
}
