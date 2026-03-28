import 'package:ceworkflow/app/utils/environment.dart';

class APIEndPoints {
  final String Version = '/v1';
  final String BaseUrl = FlavorConfig.instance.values.baseUrl;
  final String Guidelines_URL = FlavorConfig.instance.values.baseUrl + '/app/guideline/get-guidelines-details';
  final String ScorecardURL = FlavorConfig.instance.values.baseUrl + '/app/score-card/data';
  final String LeaderboardMonthYearURL = FlavorConfig.instance.values.baseUrl + '/app/leader-board/incentive-month-year';
  final String LeaderboardLoadFilterDataURL = FlavorConfig.instance.values.baseUrl + '/app/filter/leaderboard-filter-data';
  final String LeaderboardApplyFilterDataURL = FlavorConfig.instance.values.baseUrl + '/app/leader-board/data';
  final String AbsentRequestReasonURL = FlavorConfig.instance.values.baseUrl + '/v2/app/api/masterdata/reasons';
  final String AbsentRequestLeaveTypeURL = FlavorConfig.instance.values.baseUrl + '/v2/app/api/masterdata/leave-types';
  final String AbsentRequestAbsentSlotURL = FlavorConfig.instance.values.baseUrl + '/v2/app/api/masterdata/absence-slots';
  final String AbsentRequestSubmitLeaveURL = FlavorConfig.instance.values.baseUrl + '/v2/app/api/leave/submit';
  final String LoginURL = FlavorConfig.instance.values.baseUrl + '/v1/oauth/ce-login';
  final String UserDetailsURL = FlavorConfig.instance.values.baseUrl + '/Cm_portalATMDetails/user-details';
  final String AppConfigURL = FlavorConfig.instance.values.baseUrl + '/v1/app/app-config';
  final String LanguageURL = FlavorConfig.instance.values.baseUrl + '/v2/app/language/list';
}
