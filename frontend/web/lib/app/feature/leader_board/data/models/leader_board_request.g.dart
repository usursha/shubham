// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leader_board_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaderBoardRequest _$LeaderBoardRequestFromJson(Map<String, dynamic> json) =>
    LeaderBoardRequest(
      monthYear: json['monthYear'] as String?,
      userType: json['userType'] as String?,
      searchKeyword: json['searchKeyword'] as String?,
      sortOrder: json['sortOrder'] as String?,
      achievedMin: (json['achievedMin'] as num?)?.toInt(),
      achievedMax: (json['achievedMax'] as num?)?.toInt(),
      zone: json['zone'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      pageIndex: (json['pageIndex'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LeaderBoardRequestToJson(LeaderBoardRequest instance) =>
    <String, dynamic>{
      'monthYear': instance.monthYear,
      'userType': instance.userType,
      'searchKeyword': instance.searchKeyword,
      'sortOrder': instance.sortOrder,
      'achievedMin': instance.achievedMin,
      'achievedMax': instance.achievedMax,
      'zone': instance.zone,
      'state': instance.state,
      'city': instance.city,
      'pageIndex': instance.pageIndex,
      'pageSize': instance.pageSize,
    };
