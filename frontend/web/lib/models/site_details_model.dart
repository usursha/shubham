class SiteDetails {
  final String atmId;
  final String psid;
  final String serialNo;
  final String bankAccount;
  final String siteCategory;
  final String techLiveDate;
  final String? closureDate;
  final String address;
  final String city;
  final String pincode;
  final String district;
  final String state;
  final String? siteLatitude;
  final String? siteLongitude;
  final String circle;

  SiteDetails({
    required this.atmId,
    required this.psid,
    required this.serialNo,
    required this.bankAccount,
    required this.siteCategory,
    required this.techLiveDate,
    required this.closureDate,
    required this.address,
    required this.city,
    required this.pincode,
    required this.district,
    required this.state,
    required this.siteLatitude,
    required this.siteLongitude,
    required this.circle,
  });

  factory SiteDetails.fromJson(Map<String, dynamic> json) {
    return SiteDetails(
      atmId: json['atmId'],
      psid: json['psid'],
      serialNo: json['serialNo'],
      bankAccount: json['bankAccount'],
      siteCategory: json['siteCategory'],
      techLiveDate: json['techLiveDate'],
      closureDate: json['closureDate'],
      address: json['address'],
      city: json['city'],
      pincode: json['pincode'],
      district: json['district'],
      state: json['state'],
      siteLatitude: json['siteLatitude'],
      siteLongitude: json['siteLongitude'],
      circle: json['circle'],
    );
  }
}
