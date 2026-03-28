import 'package:ceworkflow/Controllers/BottomNavigationBarController/network_status_notifier.dart';
import 'package:ceworkflow/app/view/shared/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConnectivityAwareWidget extends ConsumerWidget {
  final Widget connectedWidget;
  final Widget disconnectedWidget;

  const ConnectivityAwareWidget({
    Key? key,
    required this.connectedWidget,
    required this.disconnectedWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final networkStatus = ref.watch(networkStatusProvider);

    switch (networkStatus) {
      case NetworkStatus.connected:
        return connectedWidget;
      case NetworkStatus.disconnected:
        return disconnectedWidget;
      case NetworkStatus.unknown:
      default:
        return LoadingWidget();
    }
  }
}
