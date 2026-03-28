import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

enum NetworkStatus { unknown, connected, disconnected }

final networkStatusProvider =
    StateNotifierProvider<NetworkStatusNotifier, NetworkStatus>(
  (ref) => NetworkStatusNotifier(),
);

class NetworkStatusNotifier extends StateNotifier<NetworkStatus> {
  NetworkStatusNotifier() : super(NetworkStatus.unknown) {
    _subscription = Connectivity().onConnectivityChanged.listen((result) {
      state = _mapConnectivityResultToState(result);
    });

    _subscriptionCheck =
        InternetConnection().onStatusChange.listen((InternetStatus status) {
      state = _mapInternetStatusResultToState(status);
    });
  }

  late StreamSubscription<List<ConnectivityResult>>
      _subscription; // Already initialized

  late StreamSubscription<InternetStatus>
      _subscriptionCheck; // Already initialized

  NetworkStatus _mapConnectivityResultToState(List<ConnectivityResult> result) {
    if (result.contains(ConnectivityResult.wifi) ||
        result.contains(ConnectivityResult.mobile)) {
      return NetworkStatus.connected;
    }
    if (result.contains(ConnectivityResult.none)) {
      return NetworkStatus.disconnected;
    }

    return NetworkStatus.unknown;
  }

  NetworkStatus _mapInternetStatusResultToState(InternetStatus result) {
    switch (result) {
      case InternetStatus.connected:
        return NetworkStatus.connected;
      case InternetStatus.disconnected:
        return NetworkStatus.disconnected;
      default:
        return NetworkStatus.unknown;
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    _subscriptionCheck.cancel();

    super.dispose();
  }
}
