class NTicketDetailsData {
  List<TicketShortDetailsData> ticketShortDetails;
  TicketCategoryCountData ticketCategoryCount;

  NTicketDetailsData({
    required this.ticketShortDetails,
    required this.ticketCategoryCount,
  });

  factory NTicketDetailsData.fromJson(Map<String, dynamic> json) {
    return NTicketDetailsData(
      ticketShortDetails: (json['ticketShortDetails'] as List)
          .map((data) => TicketShortDetailsData.fromJson(data))
          .toList(),
      ticketCategoryCount:
          TicketCategoryCountData.fromJson(json['ticketCategoryCount']),
    );
  }
}

class TicketShortDetailsData {
  final String atmId;
  final int flagStatus;
  final String subCall;
  final String ticketNumber;
  final String bank;
  final String siteName;
  final String owner;
  final String vendor;
  final String error;
  final String downTime;
  final double priorityScore;
  final String eventGroup;
  final int isBreakdown;
  final int isUpdated;
  final int isTimedOut;
  final int isTravelling;
  final String? travelTime;
  final int travelEta;
  final String etaDateTime;
  final String etaTimeout;
  //FluffyColor color;

  TicketShortDetailsData(
      {required this.atmId,
      //required this.color,
      required this.flagStatus,
      required this.subCall,
      required this.ticketNumber,
      required this.bank,
      required this.siteName,
      required this.owner,
      required this.vendor,
      required this.error,
      required this.downTime,
      required this.priorityScore,
      required this.eventGroup,
      required this.isBreakdown,
      required this.isUpdated,
      required this.isTimedOut,
      required this.isTravelling,
      this.travelTime,
      required this.travelEta,
      required this.etaDateTime,
      required this.etaTimeout});

  factory TicketShortDetailsData.fromJson(Map<String, dynamic> json) {
    return TicketShortDetailsData(
      atmId: json['atmId'] ?? "",
      flagStatus: json['flagStatus'],
      subCall: json['subcall'],
      etaTimeout: json['etaTimeout'],
      ticketNumber: json['ticketNumber'] ?? "",
      bank: json['bank'] ?? "",
      siteName: json['siteName'] ?? "",
      owner: json['owner'] ?? "",
      vendor: json['vendor'] ?? "",
      error: json['error'] ?? "",
      etaDateTime: json['etaDateTime'] ?? "",
      downTime: json['downTime'] ?? "",
      priorityScore: json['priorityScore'].toDouble(),
      eventGroup: json['eventGroup'] ?? "",
      isBreakdown: json['isBreakdown'] ?? 0,
      isUpdated: json['isUpdated'] ?? 0,
      isTimedOut: json['isTimedOut'] ?? 0,
      isTravelling: json['isTravelling'] ?? 0,
      travelTime: json['travelTime'],
      travelEta: json['travelEta'],
      // color: FluffyColor.fromJson(json["color"]),
    );
  }
}

// class FluffyColor {
//   String border;
//   String fill;
//
//   FluffyColor({
//     required this.border,
//     required this.fill,
//   });
//
//   factory FluffyColor.fromJson(Map<String, dynamic> json) => FluffyColor(
//         border: json["border"],
//         fill: json["fill"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "border": border,
//         "fill": fill,
//       };
// }

class TicketCategoryCountData {
  int total;
  int cash;
  int communication;
  int hardwareFault;
  int supervisory;
  int others;

  TicketCategoryCountData({
    required this.total,
    required this.cash,
    required this.communication,
    required this.hardwareFault,
    required this.supervisory,
    required this.others,
  });

  factory TicketCategoryCountData.fromJson(Map<String, dynamic> json) {
    return TicketCategoryCountData(
      total: json['total'],
      cash: json['cash'],
      communication: json['communication'],
      hardwareFault: json['hardwareFault'],
      supervisory: json['supervisory'],
      others: json['others'],
    );
  }
}
