import 'package:flutter/material.dart';

class NullableValueChangeNotifier<T> extends ChangeNotifier {
  T? _data;

  NullableValueChangeNotifier();

  T? get data => _data;

  void update(T? data) {
    _data = data;
    if (_data != data) {
      notifyListeners();
    }
  }

  void set(T data) {
    _data = data;
    notifyListeners();
  }
}

class LazyValueChangeNotifier<T> extends ChangeNotifier {
  late T _data;

  LazyValueChangeNotifier();

  T get data => _data;

  void update(T data) {
    _data = data;
    if (_data != data) {
      notifyListeners();
    }
  }

  void set(T data) {
    _data = data;
    notifyListeners();
  }
}

class ValueChangeNotifier<T> extends ChangeNotifier {
  T _data;

  ValueChangeNotifier(this._data);

  T get data => _data;

  void update(T data) {
    _data = data;
    if (_data != data) {
      notifyListeners();
    }
  }

  void set(T data) {
    _data = data;
    notifyListeners();
  }
}
