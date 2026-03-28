import 'dart:convert';

class TicketShortDetails {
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
  final int travelTime;
  final int travelEta;
  final String etaDateTime;
  final String etaTimeout;
  FluffyColor color;

  TicketShortDetails({
    required this.atmId,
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
    required this.travelTime,
    required this.travelEta,
    required this.etaDateTime,
    required this.etaTimeout,
    required this.color,
  });

  factory TicketShortDetails.fromJson(Map<String, dynamic> json) {
    return TicketShortDetails(
      atmId: json['atmId'],
      flagStatus: json['flagStatus'],
      subCall: json['subcall'],
      ticketNumber: json['ticketNumber'],
      bank: json['bank'],
      siteName: json['siteName'],
      owner: json['owner'],
      vendor: json['vendor'],
      error: json['error'],
      downTime: json['downTime'],
      priorityScore: json['priorityScore'].toDouble(),
      eventGroup: json['eventGroup'],
      isBreakdown: json['isBreakdown'] ?? 0,
      isUpdated: json['isUpdated'] ?? 0,
      isTimedOut: json['isTimedOut'] ?? 0,
      isTravelling: json['isTravelling'] ?? 0,
      travelTime: json['travelTime'] ?? 0,
      travelEta: json['travelEta'] ?? "",
      etaDateTime: json['etaDateTime'] ?? "",
      etaTimeout: json['etaTimeout'] ?? "",
      color: FluffyColor.fromJson(json["color"]),
    );
  }
}

class FluffyColor {
  String border;
  String fill;

  FluffyColor({
    required this.border,
    required this.fill,
  });

  factory FluffyColor.fromJson(Map<String, dynamic> json) => FluffyColor(
        border: json["border"] ?? "",
        fill: json["fill"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "border": border,
        "fill": fill,
      };
}

class TicketCategoryCount {
  final int total;
  final int cash;
  final int communication;
  final int hardwareFault;
  final int supervisory;
  final int others;

  TicketCategoryCount({
    required this.total,
    required this.cash,
    required this.communication,
    required this.hardwareFault,
    required this.supervisory,
    required this.others,
  });

  factory TicketCategoryCount.fromJson(Map<String, dynamic> json) {
    return TicketCategoryCount(
      total: json['total'],
      cash: json['cash'],
      communication: json['communication'],
      hardwareFault: json['hardwareFault'],
      supervisory: json['supervisory'],
      others: json['others'],
    );
  }
}

class TicketData {
  final List<TicketShortDetails> ticketShortDetails;
  final TicketCategoryCount ticketCategoryCount;

  TicketData({
    required this.ticketShortDetails,
    required this.ticketCategoryCount,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) {
    return TicketData(
      ticketShortDetails: List<TicketShortDetails>.from(
        json['ticketShortDetails']
            .map((ticket) => TicketShortDetails.fromJson(ticket)),
      ),
      ticketCategoryCount: TicketCategoryCount.fromJson(
        json['ticketCategoryCount'],
      ),
    );
  }
}

// Parsing function
TicketData parseTicketData(String jsonStr) {
  final jsonData = jsonDecode(jsonStr);
  return TicketData.fromJson(jsonData);
}
