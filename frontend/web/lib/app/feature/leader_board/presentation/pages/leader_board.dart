import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';

import '../../../../../View/CM/Controllers/side_bar_controller.dart';
import '../../../../core/boot_up/injection_container.dart';
import '../widgets/top_header_widget.dart';

@RoutePage(name: "LeaderBoardRoute")
class LeaderBoard extends ConsumerStatefulWidget {
  const LeaderBoard({super.key});

  @override
  ConsumerState<LeaderBoard> createState() => _Data1State();
}

class _Data1State extends ConsumerState<LeaderBoard> {
  @override
  Widget build(BuildContext context) {
    print("current router ${context.router.toString()}");
    print(context.router);
    print(context.router.currentUrl);
    print(context.router.current.name);
    print(context.router.current.path);

    return ResponsiveSizer(
        context: context,
        builder: (context, ori, size) {
          return TopHeaderWidget();
        });
  }
}
