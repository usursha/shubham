class TicketDetails {
  final String srNo;
  final String customer;
  final String equipmentId;
  final String model;
  final String atmCategory;
  final String atmClassification;
  final String callDate;
  final String createdDate;
  final String callType;
  final String subCallType;
  final String completionDateWithTime;
  final int downtimeInMins;
  final String vendor;
  final String serviceCode;
  final String diagnosis;
  final String eventCode;
  final String helpdeskName;
  final String lastAllocatedTime;
  final String lastComment;
  final String lastActivity;
  final String status;
  final String subStatus;
  final String ro;
  final String site;
  final String city;
  final String locationName;
  final String state;
  final String nextFollowup;
  final String address;

  TicketDetails({
    required this.srNo,
    required this.customer,
    required this.equipmentId,
    required this.model,
    required this.atmCategory,
    required this.atmClassification,
    required this.callDate,
    required this.createdDate,
    required this.callType,
    required this.subCallType,
    required this.completionDateWithTime,
    required this.downtimeInMins,
    required this.vendor,
    required this.serviceCode,
    required this.diagnosis,
    required this.eventCode,
    required this.helpdeskName,
    required this.lastAllocatedTime,
    required this.lastComment,
    required this.lastActivity,
    required this.status,
    required this.subStatus,
    required this.ro,
    required this.site,
    required this.city,
    required this.locationName,
    required this.state,
    required this.nextFollowup,
    required this.address,
  });

  factory TicketDetails.fromJson(Map<String, dynamic> json) {
    return TicketDetails(
      srNo: json['srno'],
      customer: json['customer'],
      equipmentId: json['equipmentid'],
      model: json['model'],
      atmCategory: json['atmcategory'],
      atmClassification: json['atmclassification'],
      callDate: json['calldate'],
      createdDate: json['createddate'],
      callType: json['calltype'],
      subCallType: json['subcalltype'],
      completionDateWithTime: json['completiondatewithtime'],
      downtimeInMins: json['downtimeinmins'],
      vendor: json['vendor'],
      serviceCode: json['servicecode'],
      diagnosis: json['diagnosis'],
      eventCode: json['eventcode'],
      helpdeskName: json['helpdeskname'],
      lastAllocatedTime: json['lastallocatedtime'],
      lastComment: json['lastcomment'],
      lastActivity: json['lastactivity'],
      status: json['status'],
      subStatus: json['substatus'],
      ro: json['ro'],
      site: json['site'],
      city: json['city'],
      locationName: json['locationname'],
      state: json['state'],
      nextFollowup: json['nextfollowup'],
      address: json['Address'],
    );
  }
}
