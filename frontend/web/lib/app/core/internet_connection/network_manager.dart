import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:ops360/Utils/navigation_service.dart';

// Events
abstract class InternetEvent {}
class InternetConnected extends InternetEvent {}
class InternetDisconnected extends InternetEvent {}

// States
abstract class InternetState {}
class InternetAvailable extends InternetState {}
class InternetUnavailable extends InternetState {}
class InternetError extends InternetState {
  final String message;
  InternetError(this.message);
}

class InternetBloc extends Bloc<InternetEvent, InternetState> {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _internetSubscription;
  String? lastRoute;

  InternetBloc() : super(InternetAvailable()) {
    // ✅ Register event handlers
    on<InternetConnected>((event, emit) => emit(InternetAvailable()));
    on<InternetDisconnected>((event, emit) => emit(InternetUnavailable()));
  //  on<InternetError>((event, emit) => emit(InternetError(event.message)));

    _startInternetMonitoring();
  }

  void _startInternetMonitoring() {
    try {
      _internetSubscription = _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
        bool isConnected = results.isNotEmpty && (results.contains(ConnectivityResult.wifi) || results.contains(ConnectivityResult.mobile));

        if (isConnected) {
          add(InternetConnected());
        } else {
          lastRoute = navState!.context.widget.toString();
          add(InternetDisconnected());
        }
      });
    } catch (e, stackTrace) {
     // add(InternetError("Failed to monitor connectivity: $e"));
      debugPrint("InternetBloc Error: $e\n$stackTrace"); // Log error for debugging
    }
  }

  @override
  Future<void> close() {
    try {
      _internetSubscription.cancel();
    } catch (e) {
      print("Error while closing InternetBloc: $e");
    }
    return super.close();
  }
}






