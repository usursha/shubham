import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardDetailsController extends ChangeNotifier {
  String DashboardDetails = "";
  bool isLoader = true;
}

final dashboardDetailsController =
    ChangeNotifierProvider<DashboardDetailsController>((ref) {
  return DashboardDetailsController();
});

///DashboardCMSynController
class DashboardCMSynopsisController extends ChangeNotifier {
  String dashboardCMSynopsisDetails = "";
  bool isLoader = true;
}

final dashboardCMSynController =
    ChangeNotifierProvider<DashboardCMSynopsisController>(
  (ref) => DashboardCMSynopsisController(),
);

class DashboardRaisedTicketCountController extends ChangeNotifier {
  String dashboardRaisedTicketCounts = "";
}

final dashboardRaisedTicketCountController =
    ChangeNotifierProvider<DashboardRaisedTicketCountController>((ref) {
  return DashboardRaisedTicketCountController();
});

//for RaisedTickets data
class RaisedTicketsController extends ChangeNotifier {
  List raisedTickets = [];
}

final raisedTicketsController =
    ChangeNotifierProvider<RaisedTicketsController>((ref) {
  return RaisedTicketsController();
});

//for CeTicketDetails Data
class CETicketsController extends ChangeNotifier {
  var raisedTickets = [];
}

final getCETicketsController = ChangeNotifierProvider<CETicketsController>(
  (ref) => CETicketsController(),
);

//for Ces personal details
class CEPersonalDetailsController extends ChangeNotifier {
  Map<String, dynamic> cePersonalDetails = {
    "userDisplayName": "NA",
    "dateOfBirth": "NA",
    "postalAddress": "NA",
    "mobileNo": "NA",
    "employeeCode": "NA",
    "circleArea": null,
    "userEmail": "NA",
    "userPhotoPath": "NA"
  };
}

final cePersonalDetailsController =
    ChangeNotifierProvider<CEPersonalDetailsController>((ref) {
  return CEPersonalDetailsController();
});

class FlagStatusController extends ChangeNotifier {
  List CmSynopsisList = [];
  int status = 0;
  bool isLoader = true;

  void updateStatus(int index) {
    if (status != null) {
      CmSynopsisList[index]["flagStatus"] = status.toString();
      notifyListeners();
    }
  }
}

final flagStatusController = ChangeNotifierProvider<FlagStatusController>(
    (ref) => FlagStatusController());

///DashboardCMSynController
class CeAtmDetailsSiteVisitController extends ChangeNotifier {
  String dashboardCMSynopsisDetails = "";
}

final ceAtmDetailsSiteVisitController =
    ChangeNotifierProvider<CeAtmDetailsSiteVisitController>(
  (ref) => CeAtmDetailsSiteVisitController(),
);
