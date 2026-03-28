// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atm_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AtmDetailsModel _$AtmDetailsModelFromJson(Map<String, dynamic> json) =>
    AtmDetailsModel(
      atmId: const StringConverter().fromJson(json['atmId']),
      psid: const StringConverter().fromJson(json['psid']),
      serialNo: const StringConverter().fromJson(json['serialNo']),
      bankAccount: const StringConverter().fromJson(json['bankAccount']),
      siteCategory: const StringConverter().fromJson(json['siteCategory']),
      techLiveDate: const StringConverter().fromJson(json['techLiveDate']),
      closureDate: const StringConverter().fromJson(json['closureDate']),
      address: const StringConverter().fromJson(json['address']),
      city: const StringConverter().fromJson(json['city']),
      pincode: const StringConverter().fromJson(json['pincode']),
      district: const StringConverter().fromJson(json['district']),
      state: const StringConverter().fromJson(json['state']),
      siteLatitude: const StringConverter().fromJson(json['siteLatitude']),
      siteLongitude: const StringConverter().fromJson(json['siteLongitude']),
      circle: const StringConverter().fromJson(json['circle']),
      atmVpiId: const StringConverter().fromJson(json['atmVpiId']),
      paid: const StringConverter().fromJson(json['paid']),
      sourcingStrategy:
          const StringConverter().fromJson(json['sourcingStrategy']),
      siteType: const StringConverter().fromJson(json['siteType']),
      siteClassification:
          const StringConverter().fromJson(json['siteClassification']),
      projectType: const StringConverter().fromJson(json['projectType']),
      atmCrmUpi: const StringConverter().fromJson(json['atmCrmUpi']),
      atmOem: const StringConverter().fromJson(json['atmOem']),
      cashLiveDate: const StringConverter().fromJson(json['cashLiveDate']),
      atmHandoverDate:
          const StringConverter().fromJson(json['atmHandoverDate']),
      siteName: const StringConverter().fromJson(json['siteName']),
      atmStatus: const StringConverter().fromJson(json['atmStatus']),
      parentBranch: const StringConverter().fromJson(json['parentBranch']),
      siteAccessHours:
          const StringConverter().fromJson(json['siteAccessHours']),
      landlordName: const StringConverter().fromJson(json['landlordName']),
      contactNumber: const StringConverter().fromJson(json['contactNumber']),
      landlordCity: const StringConverter().fromJson(json['landlordCity']),
      landlordEmailId:
          const StringConverter().fromJson(json['landlordEmailId']),
      parentCity: const StringConverter().fromJson(json['parentCity']),
      parentPinCode: const StringConverter().fromJson(json['parentPinCode']),
      parentDistrict: const StringConverter().fromJson(json['parentDistrict']),
      parentAddress: const StringConverter().fromJson(json['parentAddress']),
      parentState: const StringConverter().fromJson(json['parentState']),
      parentCircle: const StringConverter().fromJson(json['parentCircle']),
    );

Map<String, dynamic> _$AtmDetailsModelToJson(AtmDetailsModel instance) =>
    <String, dynamic>{
      'atmId': const StringConverter().toJson(instance.atmId),
      'psid': const StringConverter().toJson(instance.psid),
      'serialNo': const StringConverter().toJson(instance.serialNo),
      'bankAccount': const StringConverter().toJson(instance.bankAccount),
      'siteCategory': const StringConverter().toJson(instance.siteCategory),
      'techLiveDate': const StringConverter().toJson(instance.techLiveDate),
      'closureDate': const StringConverter().toJson(instance.closureDate),
      'address': const StringConverter().toJson(instance.address),
      'city': const StringConverter().toJson(instance.city),
      'pincode': const StringConverter().toJson(instance.pincode),
      'district': const StringConverter().toJson(instance.district),
      'state': const StringConverter().toJson(instance.state),
      'siteLatitude': const StringConverter().toJson(instance.siteLatitude),
      'siteLongitude': const StringConverter().toJson(instance.siteLongitude),
      'circle': const StringConverter().toJson(instance.circle),
      'atmVpiId': const StringConverter().toJson(instance.atmVpiId),
      'paid': const StringConverter().toJson(instance.paid),
      'sourcingStrategy':
          const StringConverter().toJson(instance.sourcingStrategy),
      'siteType': const StringConverter().toJson(instance.siteType),
      'siteClassification':
          const StringConverter().toJson(instance.siteClassification),
      'projectType': const StringConverter().toJson(instance.projectType),
      'atmCrmUpi': const StringConverter().toJson(instance.atmCrmUpi),
      'atmOem': const StringConverter().toJson(instance.atmOem),
      'cashLiveDate': const StringConverter().toJson(instance.cashLiveDate),
      'atmHandoverDate':
          const StringConverter().toJson(instance.atmHandoverDate),
      'siteName': const StringConverter().toJson(instance.siteName),
      'atmStatus': const StringConverter().toJson(instance.atmStatus),
      'parentBranch': const StringConverter().toJson(instance.parentBranch),
      'siteAccessHours':
          const StringConverter().toJson(instance.siteAccessHours),
      'landlordName': const StringConverter().toJson(instance.landlordName),
      'contactNumber': const StringConverter().toJson(instance.contactNumber),
      'landlordCity': const StringConverter().toJson(instance.landlordCity),
      'landlordEmailId':
          const StringConverter().toJson(instance.landlordEmailId),
      'parentCity': const StringConverter().toJson(instance.parentCity),
      'parentPinCode': const StringConverter().toJson(instance.parentPinCode),
      'parentDistrict': const StringConverter().toJson(instance.parentDistrict),
      'parentAddress': const StringConverter().toJson(instance.parentAddress),
      'parentState': const StringConverter().toJson(instance.parentState),
      'parentCircle': const StringConverter().toJson(instance.parentCircle),
    };
