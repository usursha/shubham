import 'dart:html' as html;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'connectivity_event.dart';
import 'connectivity_state.dart';

class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  ConnectivityBloc()
      : super(html.window.navigator.onLine!
            ? ConnectivityOnline()
            : ConnectivityOffline()) {
    // Listen to online and offline events
    html.window.addEventListener('online', _onOnline);
    html.window.addEventListener('offline', _onOffline);
  }

  void _onOnline([_]) {
    add(ConnectivityChanged(true));
  }

  void _onOffline([_]) {
    add(ConnectivityChanged(false));
  }

  @override
  Stream<ConnectivityState> mapEventToState(ConnectivityEvent event) async* {
    if (event is ConnectivityChanged) {
      if (event.isOnline) {
        yield ConnectivityOnline();
      } else {
        yield ConnectivityOffline();
      }
    }
  }

  @override
  Future<void> close() {
    // Remove listeners when the BLoC is closed
    html.window.removeEventListener('online', _onOnline);
    html.window.removeEventListener('offline', _onOffline);
    return super.close();
  }
}
