import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/notification/notification_bloc.dart';
import 'package:ops360/app/feature/notification/presentation/widgets/notification_filters.dart';

import '../../domain/entities/notification_filters.dart';
import '../widgets/notification_tab_view.dart';
import '../widgets/notification_type_tab_bar.dart';

@RoutePage()
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const __Body();
  }
}

class __Body extends StatefulWidget {
  const __Body();

  @override
  createState() => ___Body();
}

class ___Body extends State<__Body> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<NotificationBloc>()
        ..add(const ResetNotificationStateEvent())
        ..add(const GetNotificationCountEvent())
        ..add(const GetNotificationFiltersEvent())
        ..add(const GetNotificationSearchSuggestionsEvent())
        ..add(const GetNotificationsEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      context: context,
      builder: (p0, p1, p2) {
        return Scaffold(
          backgroundColor: ColorWrapper.backgroundColor,
          body: Padding(
            padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Notifications",
                      style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                    ),
                  ],
                ),
                const Gap(4),
                Text(
                  "All your notifications at one place.",
                  style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                ),
                const Gap(16),
                const NotificationTypeTabBar(),
                Gap(16.px),
                const NotificationFiltersSection(),
                const Expanded(
                  child: NotificationTabView(),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
