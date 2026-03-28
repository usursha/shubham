import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:ops360/Utils/utils.dart';

class JsonOps {
  static Future<Map<String, dynamic>?> readAssetJson(String path) async {
    String jsonString = await rootBundle.loadString(path);
    return jsonDecode(jsonString);
  }

  static Future<Map<String, dynamic>?> tryReadAssetJson(String asset) async {
    try {
      return await readAssetJson(asset);
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  static Future<Map<String, dynamic>?> readFileJson(String filePath) async {
    final file = File(filePath);
    String jsonString = await file.readAsString();
    return jsonDecode(jsonString);
  }

  static Future<Map<String, dynamic>?> tryReadFileJson(String filePath) async {
    try {
      return await readFileJson(filePath);
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  static Future readAsset(String path) async {
    var data = await rootBundle.loadString(path);
    return data;
  }

  static Future tryReadAsset(String path) async {
    try {
      return readAsset(path);
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  static void printJson(Map<String, dynamic> json, {String? tag}) {
    debugPrint(Utils.concatTwoWords(tag, jsonEncode(json)));
  }
}
