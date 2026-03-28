import 'dart:convert';

extension MapOps on Map {
  String get json => jsonEncode(this);
}
