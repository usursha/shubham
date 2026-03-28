import 'dart:io';
import 'dart:math';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/repository/telemetry_repo/telemetry_repo.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/src/foundation/change_notifier.dart';
import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/models/telemetry/telemetry_model.dart';
import '../../app/models/telemetry/telemetry_response_model.dart';

/// @Author: Sachin Upadhyay
/// Date: 2025-02-19
/// Purpose: This file contains the logic  for telemetry operations(we are getting callback of every touch event in the app, and storing at server side for future inspection if require)

class TelemetryController extends ChangeNotifier {
  final _telemetryRepo = TelemetryRepo();
  Timer? _timer;
  List<Map<String, dynamic>> _eventQueue = [];
  Ref ref;
  String _randomId = '';
  String userName = '';
  String _model = '';
  String _osVersion = '';
  String _platform = '';
  bool _isLoading = true;

  String get model => _model;
  String get osVersion => _osVersion;
  String get platform => _platform;
  bool get isLoading => _isLoading;

  TelemetryController(this.ref);

  /// Start sending events periodically
  void startSendingEvents() {
    generateRandomString();
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
      if (_eventQueue.isNotEmpty) {
        _sendEvents();
      }
    });
    debugPrint("Event Started");
  }

  /// Collect event and add it to the queue
  void collectEvent(CollectEvents data) {
    debugPrint("os_version ${osVersion} model ${model}");
    CollectEvents collectEvent = data;
    collectEvent.userName = userName;
    collectEvent.insertDateTime = DateTime.now().toIso8601String();
    collectEvent.journeyId = _randomId;
    collectEvent.deviceModel = model;
    collectEvent.osVersion = osVersion;
    _eventQueue.add(collectEvent.toJson());
    notifyListeners(); // Notify listeners that state has changed
  }

  /// Method to fetch device information
  Future<void> fetchDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    try {
      if (Platform.isAndroid) {
        _platform = "Android";
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        _model = androidInfo.name;
        _osVersion = androidInfo.version.release;
      } else {
        _platform = "iOS";
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        _model = iosInfo.utsname.machine;
        _osVersion = iosInfo.systemVersion;
      }

      _isLoading = false; /// Set loading to false once data is fetched
      notifyListeners(); /// Notify listeners to rebuild the UI

    } catch (e) {
      /// Catch any exception that occurs during the fetching process
      _isLoading = false;
      debugPrint("device info error $e");
     // _errorMessage = "Failed to fetch device information: $e";
      notifyListeners();
    }
  }

  /// Send events to the server
  Future<void> _sendEvents() async {
    try {
      if (_eventQueue.isEmpty) return;

      final List<Map<String, dynamic>> eventsToSend = List.from(_eventQueue); // Copy events


      Map<String,dynamic> body = {
        "data" : eventsToSend
      };

      eventsToSend.map((e){debugPrint("telemetry called ${e.entries}");}).toList();

      if(eventsToSend.isNotEmpty){
        final response = await _telemetryRepo.sendTelemetryData(body,ref);
        if (response.keys.first == 'true') {

          TelemtryResponse? updateWorkModeResponseModel = telemtryResponseFromJson(jsonEncode(response.values.first));

          if(updateWorkModeResponseModel.responseCode == 200)
          {
            _eventQueue.clear();
            notifyListeners(); // Notify listeners that state has changed
          } else {

          }
          notifyListeners();
        }
      }

    } catch (e) {
      print('Error sending events: $e');
    }
  }

   ///Generates Unique id for every login session
   void generateRandomString(){
    _randomId = Random().nextDouble().toString();
    notifyListeners();
   }


  void clearRandomId(){
    _randomId = "";
  }

   getRandomId(){
    return _randomId;
  }

   getUserId() async{
    userName = await SharedPrefUtils.getString('username') ?? "";
    notifyListeners();
  }

  clearUserName(){
    userName = "";
  }

  clearDeviceInfo(){
    _model = "";
    _osVersion = "";
  }



  void stopSendingEvents() {
    _timer?.cancel();
    print('Telemetry event sending stopped.');
    clearRandomId();
    clearUserName();
    clearDeviceInfo();
    notifyListeners();
  }

  ///HomeScreen tab clicked callback.
  String tabClicked({required int value}) {
    const tabMessages = {
      0: "Down Call tab clicked",
      1: "Time Out tab clicked",
      2: "Updated Tickets tab clicked",
    };

    return tabMessages[value] ?? "Unknown tab clicked"; // Default message if value is not found
  }


  ///Bottom navigation tab clicked callback.
  String bottomNavigationBarClicked({required int value}) {
    const tabMessages = {
      0: "Home button clicked",
      1: "Assigned atm's button clicked",
      2: "Create task button clicked",
      3: "Search button clicked",
      4: "Profile button clicked"
    };

    return tabMessages[value] ?? "Unknown tab clicked"; // Default message if value is not found
  }

  ///Notification Screen Tabs
  String notificationScreenTabs({required int value}) {
    const tabMessages = {
      0: "All tab clicked",
      1: "Announcements tab clicked",
      2: "Tickets tab clicked"
    };

    return tabMessages[value] ?? "Unknown tab clicked"; // Default message if value is not found
  }

  ///Filter List Tabs under Atm History Screen Tabs
  String filterListScreenTabs({required int value}) {
    const tabMessages = {
      0: "Category",
      1: "Sub-Category",
      2: "Owner",
      3: "Time",
      4: "Date"
    };

    return tabMessages[value] ?? "Unknown tab clicked"; // Default message if value is not found
  }

  ///Notification Screen Tabs
  String assignedAtmsTransactionTabClicked({required int value}) {
    const tabMessages = {
      0: "All tab clicked",
      1: "Uptime tab clicked",
      2: "Transaction tab clicked"
    };

    return tabMessages[value] ?? "Unknown tab clicked"; // Default message if value is not found
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

// Provider for TelemetryService
final telemetryServiceController = ChangeNotifierProvider<TelemetryController>(
      (ref) => TelemetryController(ref),
);
