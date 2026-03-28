// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i48;
import 'package:flutter/cupertino.dart' as _i50;
import 'package:flutter/foundation.dart' as _i49;
import 'package:flutter/material.dart' as _i51;
import 'package:ops360/app/feature/atm_details/presentation/presentation/atm_details_screen_new.dart'
    as _i4;
import 'package:ops360/app/feature/atm_wise_report/presentation/pages/atm_wise_report.dart'
    as _i5;
import 'package:ops360/app/feature/bulk_mapping/presentation/pages/bulk_mapping_screen.dart'
    as _i6;
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/pages/ce_permanent_mapping_details.dart'
    as _i8;
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/pages/ce_permanent_mapping_page.dart'
    as _i9;
import 'package:ops360/app/feature/ce_temp_mapping/presentation/pages/temp_mapping_screen.dart'
    as _i36;
import 'package:ops360/app/feature/ce_wise_report/presentation/pages/ce_wise_report_page.dart'
    as _i10;
import 'package:ops360/app/feature/down_tickets_report/presentation/pages/down_tickets_report_page.dart'
    as _i13;
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/reset_mapping_bloc/reset_mapping_bloc.dart'
    as _i52;
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/pages/expiring_temp_mapping_page.dart'
    as _i14;
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/pages/extend_temp_mapping_page.dart'
    as _i15;
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/pages/modify_ce_mapping.dart'
    as _i27;
import 'package:ops360/app/feature/home/presentation/pages/home_page.dart'
    as _i18;
import 'package:ops360/app/feature/index_of_atm/presentation/pages/index_of_atm_new_screen.dart'
    as _i19;
import 'package:ops360/app/feature/index_of_ce/presentation/pages/index_of_ce_ce_details_page.dart'
    as _i21;
import 'package:ops360/app/feature/index_of_ce/presentation/pages/index_of_ce_page.dart'
    as _i20;
import 'package:ops360/app/feature/index_of_tickets/presentation/pages/index_of_tickets_page.dart'
    as _i22;
import 'package:ops360/app/feature/language/presentation/pages/language_page.dart'
    as _i23;
import 'package:ops360/app/feature/leader_board/presentation/pages/leader_board.dart'
    as _i24;
import 'package:ops360/app/feature/login/presentation/pages/login.dart' as _i25;
import 'package:ops360/app/feature/my_scorecard/presentation/pages/my_scorecard.dart'
    as _i28;
import 'package:ops360/app/feature/notification/presentation/pages/notification_page.dart'
    as _i29;
import 'package:ops360/app/feature/profile/presentation/pages/articles_page.dart'
    as _i2;
import 'package:ops360/app/feature/profile/presentation/pages/change_password_page.dart'
    as _i11;
import 'package:ops360/app/feature/profile/presentation/pages/documentation_page.dart'
    as _i12;
import 'package:ops360/app/feature/profile/presentation/pages/help_faq_page.dart'
    as _i16;
import 'package:ops360/app/feature/profile/presentation/pages/privacy_page.dart'
    as _i30;
import 'package:ops360/app/feature/profile/presentation/pages/profile_page.dart'
    as _i31;
import 'package:ops360/app/feature/profile/presentation/pages/quick_faq_page.dart'
    as _i32;
import 'package:ops360/app/feature/profile/presentation/pages/video_guideline_page.dart'
    as _i47;
import 'package:ops360/app/feature/team_leaderboard/presentation/pages/team_leaderboard.dart'
    as _i35;
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/pages/temporary_ce_auto_mapping_page.dart'
    as _i37;
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/presentation/pages/manual_assigned_ce_screen.dart'
    as _i26;
import 'package:ops360/app/feature/ticket_archive/presentation/pages/ticket_archive_page.dart'
    as _i38;
import 'package:ops360/app/feature/ticket_details_page/presentation/pages/ticket_details_page.dart'
    as _i40;
import 'package:ops360/app/feature/ticket_details_page/presentation/pages/ticket_remark_history.dart'
    as _i44;
import 'package:ops360/app/feature/ticket_history_page/presentation/pages/ticket_history_page.dart'
    as _i42;
import 'package:ops360/View/Auth/password_update/reset_password_page.dart'
    as _i34;
import 'package:ops360/View/Auth/password_update/update_password_page.dart'
    as _i46;
import 'package:ops360/View/CM/View/Screens/atm_details/atm_details_screen.dart'
    as _i3;
import 'package:ops360/View/CM/View/Screens/CE_Details/ce_details_screen.dart'
    as _i7;
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/remark_history_screen.dart'
    as _i33;
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_details_breakdown_screen.dart'
    as _i39;
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_history_screen.dart'
    as _i43;
import 'package:ops360/View/CM/View/Screens/flagged_ticket/flagged_ticket_screen.dart'
    as _i1;
import 'package:ops360/View/CM/View/Screens/Home/home.dart' as _i17;
import 'package:ops360/View/CM/View/Screens/Home/Widget/ticket_for_cm_approval_screen.dart'
    as _i41;
import 'package:ops360/View/CM/View/Screens/Tickets/ticket_screen.dart' as _i45;

/// generated route for
/// [_i1.AllFlaggedTicketScreen]
class AllFlaggedTicketRoute extends _i48.PageRouteInfo<void> {
  const AllFlaggedTicketRoute({List<_i48.PageRouteInfo>? children})
    : super(AllFlaggedTicketRoute.name, initialChildren: children);

  static const String name = 'AllFlaggedTicketRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i1.AllFlaggedTicketScreen();
    },
  );
}

/// generated route for
/// [_i2.ArticlesPage]
class ArticlesRoute extends _i48.PageRouteInfo<void> {
  const ArticlesRoute({List<_i48.PageRouteInfo>? children})
    : super(ArticlesRoute.name, initialChildren: children);

  static const String name = 'ArticlesRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i2.ArticlesPage();
    },
  );
}

/// generated route for
/// [_i3.AtmDetailsScreen]
class AtmDetailsRoute extends _i48.PageRouteInfo<AtmDetailsRouteArgs> {
  AtmDetailsRoute({
    _i49.Key? key,
    String atmId = '',
    String ceName = '',
    String lastUpdatedDate = '',
    String userId = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         AtmDetailsRoute.name,
         args: AtmDetailsRouteArgs(
           key: key,
           atmId: atmId,
           ceName: ceName,
           lastUpdatedDate: lastUpdatedDate,
           userId: userId,
         ),
         rawQueryParams: {
           'atmId': atmId,
           'ceName': ceName,
           'lastUpdatedDate': lastUpdatedDate,
           'userId': userId,
         },
         initialChildren: children,
       );

  static const String name = 'AtmDetailsRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<AtmDetailsRouteArgs>(
        orElse:
            () => AtmDetailsRouteArgs(
              atmId: queryParams.getString('atmId', ''),
              ceName: queryParams.getString('ceName', ''),
              lastUpdatedDate: queryParams.getString('lastUpdatedDate', ''),
              userId: queryParams.getString('userId', ''),
            ),
      );
      return _i3.AtmDetailsScreen(
        key: args.key,
        atmId: args.atmId,
        ceName: args.ceName,
        lastUpdatedDate: args.lastUpdatedDate,
        userId: args.userId,
      );
    },
  );
}

class AtmDetailsRouteArgs {
  const AtmDetailsRouteArgs({
    this.key,
    this.atmId = '',
    this.ceName = '',
    this.lastUpdatedDate = '',
    this.userId = '',
  });

  final _i49.Key? key;

  final String atmId;

  final String ceName;

  final String lastUpdatedDate;

  final String userId;

  @override
  String toString() {
    return 'AtmDetailsRouteArgs{key: $key, atmId: $atmId, ceName: $ceName, lastUpdatedDate: $lastUpdatedDate, userId: $userId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AtmDetailsRouteArgs) return false;
    return key == other.key &&
        atmId == other.atmId &&
        ceName == other.ceName &&
        lastUpdatedDate == other.lastUpdatedDate &&
        userId == other.userId;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      atmId.hashCode ^
      ceName.hashCode ^
      lastUpdatedDate.hashCode ^
      userId.hashCode;
}

/// generated route for
/// [_i4.AtmDetailsScreenNew]
class AtmDetailsRouteNew extends _i48.PageRouteInfo<AtmDetailsRouteNewArgs> {
  AtmDetailsRouteNew({
    _i49.Key? key,
    String atmId = '',
    String nameOfCE = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         AtmDetailsRouteNew.name,
         args: AtmDetailsRouteNewArgs(
           key: key,
           atmId: atmId,
           nameOfCE: nameOfCE,
         ),
         rawQueryParams: {'atmId': atmId, 'nameOfCE': nameOfCE},
         initialChildren: children,
       );

  static const String name = 'AtmDetailsRouteNew';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<AtmDetailsRouteNewArgs>(
        orElse:
            () => AtmDetailsRouteNewArgs(
              atmId: queryParams.getString('atmId', ''),
              nameOfCE: queryParams.getString('nameOfCE', ''),
            ),
      );
      return _i4.AtmDetailsScreenNew(
        key: args.key,
        atmId: args.atmId,
        nameOfCE: args.nameOfCE,
      );
    },
  );
}

class AtmDetailsRouteNewArgs {
  const AtmDetailsRouteNewArgs({this.key, this.atmId = '', this.nameOfCE = ''});

  final _i49.Key? key;

  final String atmId;

  final String nameOfCE;

  @override
  String toString() {
    return 'AtmDetailsRouteNewArgs{key: $key, atmId: $atmId, nameOfCE: $nameOfCE}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AtmDetailsRouteNewArgs) return false;
    return key == other.key &&
        atmId == other.atmId &&
        nameOfCE == other.nameOfCE;
  }

  @override
  int get hashCode => key.hashCode ^ atmId.hashCode ^ nameOfCE.hashCode;
}

/// generated route for
/// [_i5.AtmWiseReportScreen]
class AtmWiseReportRoute extends _i48.PageRouteInfo<void> {
  const AtmWiseReportRoute({List<_i48.PageRouteInfo>? children})
    : super(AtmWiseReportRoute.name, initialChildren: children);

  static const String name = 'AtmWiseReportRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i5.AtmWiseReportScreen();
    },
  );
}

/// generated route for
/// [_i6.BulkMappingScreen]
class BulkMappingRoute extends _i48.PageRouteInfo<BulkMappingRouteArgs> {
  BulkMappingRoute({
    _i49.Key? key,
    String userName = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         BulkMappingRoute.name,
         args: BulkMappingRouteArgs(key: key, userName: userName),
         rawQueryParams: {'userName': userName},
         initialChildren: children,
       );

  static const String name = 'BulkMappingRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<BulkMappingRouteArgs>(
        orElse:
            () => BulkMappingRouteArgs(
              userName: queryParams.getString('userName', ''),
            ),
      );
      return _i6.BulkMappingScreen(key: args.key, userName: args.userName);
    },
  );
}

class BulkMappingRouteArgs {
  const BulkMappingRouteArgs({this.key, this.userName = ''});

  final _i49.Key? key;

  final String userName;

  @override
  String toString() {
    return 'BulkMappingRouteArgs{key: $key, userName: $userName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BulkMappingRouteArgs) return false;
    return key == other.key && userName == other.userName;
  }

  @override
  int get hashCode => key.hashCode ^ userName.hashCode;
}

/// generated route for
/// [_i7.CeDetailsScreen]
class CeDetailsRoute extends _i48.PageRouteInfo<CeDetailsRouteArgs> {
  CeDetailsRoute({
    _i50.Key? key,
    String name = '',
    String userId = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         CeDetailsRoute.name,
         args: CeDetailsRouteArgs(key: key, name: name, userId: userId),
         rawQueryParams: {'name': name, 'userId': userId},
         initialChildren: children,
       );

  static const String name = 'CeDetailsRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<CeDetailsRouteArgs>(
        orElse:
            () => CeDetailsRouteArgs(
              name: queryParams.getString('name', ''),
              userId: queryParams.getString('userId', ''),
            ),
      );
      return _i7.CeDetailsScreen(
        key: args.key,
        name: args.name,
        userId: args.userId,
      );
    },
  );
}

class CeDetailsRouteArgs {
  const CeDetailsRouteArgs({this.key, this.name = '', this.userId = ''});

  final _i50.Key? key;

  final String name;

  final String userId;

  @override
  String toString() {
    return 'CeDetailsRouteArgs{key: $key, name: $name, userId: $userId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CeDetailsRouteArgs) return false;
    return key == other.key && name == other.name && userId == other.userId;
  }

  @override
  int get hashCode => key.hashCode ^ name.hashCode ^ userId.hashCode;
}

/// generated route for
/// [_i8.CePermanentMappingDetails]
class CePermanentMappingDetailsRoute
    extends _i48.PageRouteInfo<CePermanentMappingDetailsRouteArgs> {
  CePermanentMappingDetailsRoute({
    _i51.Key? key,
    required String userid,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         CePermanentMappingDetailsRoute.name,
         args: CePermanentMappingDetailsRouteArgs(key: key, userid: userid),
         rawPathParams: {'userid': userid},
         initialChildren: children,
       );

  static const String name = 'CePermanentMappingDetailsRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<CePermanentMappingDetailsRouteArgs>(
        orElse:
            () => CePermanentMappingDetailsRouteArgs(
              userid: pathParams.getString('userid'),
            ),
      );
      return _i8.CePermanentMappingDetails(key: args.key, userid: args.userid);
    },
  );
}

class CePermanentMappingDetailsRouteArgs {
  const CePermanentMappingDetailsRouteArgs({this.key, required this.userid});

  final _i51.Key? key;

  final String userid;

  @override
  String toString() {
    return 'CePermanentMappingDetailsRouteArgs{key: $key, userid: $userid}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CePermanentMappingDetailsRouteArgs) return false;
    return key == other.key && userid == other.userid;
  }

  @override
  int get hashCode => key.hashCode ^ userid.hashCode;
}

/// generated route for
/// [_i9.CePermanentMappingPage]
class CePermanentMappingPageRoute extends _i48.PageRouteInfo<void> {
  const CePermanentMappingPageRoute({List<_i48.PageRouteInfo>? children})
    : super(CePermanentMappingPageRoute.name, initialChildren: children);

  static const String name = 'CePermanentMappingPageRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i9.CePermanentMappingPage();
    },
  );
}

/// generated route for
/// [_i10.CeWiseReportPage]
class CeWiseReportRoute extends _i48.PageRouteInfo<void> {
  const CeWiseReportRoute({List<_i48.PageRouteInfo>? children})
    : super(CeWiseReportRoute.name, initialChildren: children);

  static const String name = 'CeWiseReportRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i10.CeWiseReportPage();
    },
  );
}

/// generated route for
/// [_i11.ChangePasswordPage]
class ChangePasswordRoute extends _i48.PageRouteInfo<void> {
  const ChangePasswordRoute({List<_i48.PageRouteInfo>? children})
    : super(ChangePasswordRoute.name, initialChildren: children);

  static const String name = 'ChangePasswordRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i11.ChangePasswordPage();
    },
  );
}

/// generated route for
/// [_i12.DocumentationPage]
class DocumentationRoute extends _i48.PageRouteInfo<void> {
  const DocumentationRoute({List<_i48.PageRouteInfo>? children})
    : super(DocumentationRoute.name, initialChildren: children);

  static const String name = 'DocumentationRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i12.DocumentationPage();
    },
  );
}

/// generated route for
/// [_i13.DownTicketsActionableReportPage]
class DownTicketsActionableReportRoute extends _i48.PageRouteInfo<void> {
  const DownTicketsActionableReportRoute({List<_i48.PageRouteInfo>? children})
    : super(DownTicketsActionableReportRoute.name, initialChildren: children);

  static const String name = 'DownTicketsActionableReportRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i13.DownTicketsActionableReportPage();
    },
  );
}

/// generated route for
/// [_i14.ExpiringTempMappingPage]
class ExpiringTempMappingRoute extends _i48.PageRouteInfo<void> {
  const ExpiringTempMappingRoute({List<_i48.PageRouteInfo>? children})
    : super(ExpiringTempMappingRoute.name, initialChildren: children);

  static const String name = 'ExpiringTempMappingRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i14.ExpiringTempMappingPage();
    },
  );
}

/// generated route for
/// [_i15.ExtendTempMappingPage]
class ExtendTempMappingRoute
    extends _i48.PageRouteInfo<ExtendTempMappingRouteArgs> {
  ExtendTempMappingRoute({
    _i51.Key? key,
    required _i52.ResetMappingBloc resetMappingBloc,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         ExtendTempMappingRoute.name,
         args: ExtendTempMappingRouteArgs(
           key: key,
           resetMappingBloc: resetMappingBloc,
         ),
         initialChildren: children,
       );

  static const String name = 'ExtendTempMappingRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExtendTempMappingRouteArgs>();
      return _i15.ExtendTempMappingPage(
        key: args.key,
        resetMappingBloc: args.resetMappingBloc,
      );
    },
  );
}

class ExtendTempMappingRouteArgs {
  const ExtendTempMappingRouteArgs({this.key, required this.resetMappingBloc});

  final _i51.Key? key;

  final _i52.ResetMappingBloc resetMappingBloc;

  @override
  String toString() {
    return 'ExtendTempMappingRouteArgs{key: $key, resetMappingBloc: $resetMappingBloc}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExtendTempMappingRouteArgs) return false;
    return key == other.key && resetMappingBloc == other.resetMappingBloc;
  }

  @override
  int get hashCode => key.hashCode ^ resetMappingBloc.hashCode;
}

/// generated route for
/// [_i16.HelpFAQPage]
class HelpFAQRoute extends _i48.PageRouteInfo<void> {
  const HelpFAQRoute({List<_i48.PageRouteInfo>? children})
    : super(HelpFAQRoute.name, initialChildren: children);

  static const String name = 'HelpFAQRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i16.HelpFAQPage();
    },
  );
}

/// generated route for
/// [_i17.Home]
class DashboardRoute extends _i48.PageRouteInfo<void> {
  const DashboardRoute({List<_i48.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i17.Home();
    },
  );
}

/// generated route for
/// [_i18.HomePage]
class HomeRoute extends _i48.PageRouteInfo<void> {
  const HomeRoute({List<_i48.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i18.HomePage();
    },
  );
}

/// generated route for
/// [_i19.IndexOfAtmNewScreen]
class IndexOfAtmNewRoute extends _i48.PageRouteInfo<void> {
  const IndexOfAtmNewRoute({List<_i48.PageRouteInfo>? children})
    : super(IndexOfAtmNewRoute.name, initialChildren: children);

  static const String name = 'IndexOfAtmNewRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i19.IndexOfAtmNewScreen();
    },
  );
}

/// generated route for
/// [_i20.IndexOfCEPage]
class IndexOfCERoute extends _i48.PageRouteInfo<void> {
  const IndexOfCERoute({List<_i48.PageRouteInfo>? children})
    : super(IndexOfCERoute.name, initialChildren: children);

  static const String name = 'IndexOfCERoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i20.IndexOfCEPage();
    },
  );
}

/// generated route for
/// [_i21.IndexOfCeCeDetailsPage]
class IndexOfCeCeDetailsRoute
    extends _i48.PageRouteInfo<IndexOfCeCeDetailsRouteArgs> {
  IndexOfCeCeDetailsRoute({
    _i51.Key? key,
    String name = '',
    String userId = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         IndexOfCeCeDetailsRoute.name,
         args: IndexOfCeCeDetailsRouteArgs(
           key: key,
           name: name,
           userId: userId,
         ),
         rawQueryParams: {'name': name, 'userId': userId},
         initialChildren: children,
       );

  static const String name = 'IndexOfCeCeDetailsRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<IndexOfCeCeDetailsRouteArgs>(
        orElse:
            () => IndexOfCeCeDetailsRouteArgs(
              name: queryParams.getString('name', ''),
              userId: queryParams.getString('userId', ''),
            ),
      );
      return _i21.IndexOfCeCeDetailsPage(
        key: args.key,
        name: args.name,
        userId: args.userId,
      );
    },
  );
}

class IndexOfCeCeDetailsRouteArgs {
  const IndexOfCeCeDetailsRouteArgs({
    this.key,
    this.name = '',
    this.userId = '',
  });

  final _i51.Key? key;

  final String name;

  final String userId;

  @override
  String toString() {
    return 'IndexOfCeCeDetailsRouteArgs{key: $key, name: $name, userId: $userId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! IndexOfCeCeDetailsRouteArgs) return false;
    return key == other.key && name == other.name && userId == other.userId;
  }

  @override
  int get hashCode => key.hashCode ^ name.hashCode ^ userId.hashCode;
}

/// generated route for
/// [_i22.IndexOfTicketsPage]
class IndexOfTicketsRoute extends _i48.PageRouteInfo<void> {
  const IndexOfTicketsRoute({List<_i48.PageRouteInfo>? children})
    : super(IndexOfTicketsRoute.name, initialChildren: children);

  static const String name = 'IndexOfTicketsRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i22.IndexOfTicketsPage();
    },
  );
}

/// generated route for
/// [_i23.LanguagePage]
class LanguageRoute extends _i48.PageRouteInfo<void> {
  const LanguageRoute({List<_i48.PageRouteInfo>? children})
    : super(LanguageRoute.name, initialChildren: children);

  static const String name = 'LanguageRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i23.LanguagePage();
    },
  );
}

/// generated route for
/// [_i24.LeaderBoard]
class LeaderBoardRoute extends _i48.PageRouteInfo<void> {
  const LeaderBoardRoute({List<_i48.PageRouteInfo>? children})
    : super(LeaderBoardRoute.name, initialChildren: children);

  static const String name = 'LeaderBoardRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i24.LeaderBoard();
    },
  );
}

/// generated route for
/// [_i25.Login]
class LoginRoute extends _i48.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i49.Key? key,
    _i48.PageRouteInfo<Object?>? onLoginSuccessRoute,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         LoginRoute.name,
         args: LoginRouteArgs(
           key: key,
           onLoginSuccessRoute: onLoginSuccessRoute,
         ),
         initialChildren: children,
       );

  static const String name = 'LoginRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LoginRouteArgs>(
        orElse: () => const LoginRouteArgs(),
      );
      return _i25.Login(
        key: args.key,
        onLoginSuccessRoute: args.onLoginSuccessRoute,
      );
    },
  );
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.onLoginSuccessRoute});

  final _i49.Key? key;

  final _i48.PageRouteInfo<Object?>? onLoginSuccessRoute;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, onLoginSuccessRoute: $onLoginSuccessRoute}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LoginRouteArgs) return false;
    return key == other.key && onLoginSuccessRoute == other.onLoginSuccessRoute;
  }

  @override
  int get hashCode => key.hashCode ^ onLoginSuccessRoute.hashCode;
}

/// generated route for
/// [_i26.ManualAssignedCeScreen]
class ManualAssignedCeRoute
    extends _i48.PageRouteInfo<ManualAssignedCeRouteArgs> {
  ManualAssignedCeRoute({
    _i50.Key? key,
    String? userid,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         ManualAssignedCeRoute.name,
         args: ManualAssignedCeRouteArgs(key: key, userid: userid),
         rawQueryParams: {'userid': userid},
         initialChildren: children,
       );

  static const String name = 'ManualAssignedCeRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<ManualAssignedCeRouteArgs>(
        orElse:
            () => ManualAssignedCeRouteArgs(
              userid: queryParams.optString('userid'),
            ),
      );
      return _i26.ManualAssignedCeScreen(key: args.key, userid: args.userid);
    },
  );
}

class ManualAssignedCeRouteArgs {
  const ManualAssignedCeRouteArgs({this.key, this.userid});

  final _i50.Key? key;

  final String? userid;

  @override
  String toString() {
    return 'ManualAssignedCeRouteArgs{key: $key, userid: $userid}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ManualAssignedCeRouteArgs) return false;
    return key == other.key && userid == other.userid;
  }

  @override
  int get hashCode => key.hashCode ^ userid.hashCode;
}

/// generated route for
/// [_i27.ModifyCeMapping]
class ModifyCeMappingRoute
    extends _i48.PageRouteInfo<ModifyCeMappingRouteArgs> {
  ModifyCeMappingRoute({
    _i51.Key? key,
    String userid = "",
    List<_i48.PageRouteInfo>? children,
  }) : super(
         ModifyCeMappingRoute.name,
         args: ModifyCeMappingRouteArgs(key: key, userid: userid),
         rawQueryParams: {'userid': userid},
         initialChildren: children,
       );

  static const String name = 'ModifyCeMappingRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<ModifyCeMappingRouteArgs>(
        orElse:
            () => ModifyCeMappingRouteArgs(
              userid: queryParams.getString('userid', ""),
            ),
      );
      return _i27.ModifyCeMapping(key: args.key, userid: args.userid);
    },
  );
}

class ModifyCeMappingRouteArgs {
  const ModifyCeMappingRouteArgs({this.key, this.userid = ""});

  final _i51.Key? key;

  final String userid;

  @override
  String toString() {
    return 'ModifyCeMappingRouteArgs{key: $key, userid: $userid}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ModifyCeMappingRouteArgs) return false;
    return key == other.key && userid == other.userid;
  }

  @override
  int get hashCode => key.hashCode ^ userid.hashCode;
}

/// generated route for
/// [_i28.MyScorecard]
class MyScoreboardRoute extends _i48.PageRouteInfo<void> {
  const MyScoreboardRoute({List<_i48.PageRouteInfo>? children})
    : super(MyScoreboardRoute.name, initialChildren: children);

  static const String name = 'MyScoreboardRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i28.MyScorecard();
    },
  );
}

/// generated route for
/// [_i29.NotificationPage]
class NotificationRoute extends _i48.PageRouteInfo<void> {
  const NotificationRoute({List<_i48.PageRouteInfo>? children})
    : super(NotificationRoute.name, initialChildren: children);

  static const String name = 'NotificationRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i29.NotificationPage();
    },
  );
}

/// generated route for
/// [_i30.PrivacyPage]
class PrivacyRoute extends _i48.PageRouteInfo<void> {
  const PrivacyRoute({List<_i48.PageRouteInfo>? children})
    : super(PrivacyRoute.name, initialChildren: children);

  static const String name = 'PrivacyRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i30.PrivacyPage();
    },
  );
}

/// generated route for
/// [_i31.ProfilePage]
class ProfileRoute extends _i48.PageRouteInfo<void> {
  const ProfileRoute({List<_i48.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i31.ProfilePage();
    },
  );
}

/// generated route for
/// [_i32.QuickFAQPage]
class QuickFAQRoute extends _i48.PageRouteInfo<void> {
  const QuickFAQRoute({List<_i48.PageRouteInfo>? children})
    : super(QuickFAQRoute.name, initialChildren: children);

  static const String name = 'QuickFAQRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i32.QuickFAQPage();
    },
  );
}

/// generated route for
/// [_i33.RemarkHistoryScreen]
class RemarkHistoryRoute extends _i48.PageRouteInfo<RemarkHistoryRouteArgs> {
  RemarkHistoryRoute({
    _i50.Key? key,
    String ticketNo = '',
    String atmId = '',
    String userId = '',
    String ceName = '',
    String lastUpdatedDate = '',
    bool isFromTicketDetails = false,
    String valueData = '',
    int flagStatus = 0,
    bool enableFlagIcon = false,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         RemarkHistoryRoute.name,
         args: RemarkHistoryRouteArgs(
           key: key,
           ticketNo: ticketNo,
           atmId: atmId,
           userId: userId,
           ceName: ceName,
           lastUpdatedDate: lastUpdatedDate,
           isFromTicketDetails: isFromTicketDetails,
           valueData: valueData,
           flagStatus: flagStatus,
           enableFlagIcon: enableFlagIcon,
         ),
         rawQueryParams: {
           'ticketNo': ticketNo,
           'atmId': atmId,
           'userId': userId,
           'ceName': ceName,
           'lastUpdatedDate': lastUpdatedDate,
           'isFromTicketDetails': isFromTicketDetails,
           'valueData': valueData,
           'flagStatus': flagStatus,
           'enableFlagIcon': enableFlagIcon,
         },
         initialChildren: children,
       );

  static const String name = 'RemarkHistoryRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<RemarkHistoryRouteArgs>(
        orElse:
            () => RemarkHistoryRouteArgs(
              ticketNo: queryParams.getString('ticketNo', ''),
              atmId: queryParams.getString('atmId', ''),
              userId: queryParams.getString('userId', ''),
              ceName: queryParams.getString('ceName', ''),
              lastUpdatedDate: queryParams.getString('lastUpdatedDate', ''),
              isFromTicketDetails: queryParams.getBool(
                'isFromTicketDetails',
                false,
              ),
              valueData: queryParams.getString('valueData', ''),
              flagStatus: queryParams.getInt('flagStatus', 0),
              enableFlagIcon: queryParams.getBool('enableFlagIcon', false),
            ),
      );
      return _i33.RemarkHistoryScreen(
        key: args.key,
        ticketNo: args.ticketNo,
        atmId: args.atmId,
        userId: args.userId,
        ceName: args.ceName,
        lastUpdatedDate: args.lastUpdatedDate,
        isFromTicketDetails: args.isFromTicketDetails,
        valueData: args.valueData,
        flagStatus: args.flagStatus,
        enableFlagIcon: args.enableFlagIcon,
      );
    },
  );
}

class RemarkHistoryRouteArgs {
  const RemarkHistoryRouteArgs({
    this.key,
    this.ticketNo = '',
    this.atmId = '',
    this.userId = '',
    this.ceName = '',
    this.lastUpdatedDate = '',
    this.isFromTicketDetails = false,
    this.valueData = '',
    this.flagStatus = 0,
    this.enableFlagIcon = false,
  });

  final _i50.Key? key;

  final String ticketNo;

  final String atmId;

  final String userId;

  final String ceName;

  final String lastUpdatedDate;

  final bool isFromTicketDetails;

  final String valueData;

  final int flagStatus;

  final bool enableFlagIcon;

  @override
  String toString() {
    return 'RemarkHistoryRouteArgs{key: $key, ticketNo: $ticketNo, atmId: $atmId, userId: $userId, ceName: $ceName, lastUpdatedDate: $lastUpdatedDate, isFromTicketDetails: $isFromTicketDetails, valueData: $valueData, flagStatus: $flagStatus, enableFlagIcon: $enableFlagIcon}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RemarkHistoryRouteArgs) return false;
    return key == other.key &&
        ticketNo == other.ticketNo &&
        atmId == other.atmId &&
        userId == other.userId &&
        ceName == other.ceName &&
        lastUpdatedDate == other.lastUpdatedDate &&
        isFromTicketDetails == other.isFromTicketDetails &&
        valueData == other.valueData &&
        flagStatus == other.flagStatus &&
        enableFlagIcon == other.enableFlagIcon;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      ticketNo.hashCode ^
      atmId.hashCode ^
      userId.hashCode ^
      ceName.hashCode ^
      lastUpdatedDate.hashCode ^
      isFromTicketDetails.hashCode ^
      valueData.hashCode ^
      flagStatus.hashCode ^
      enableFlagIcon.hashCode;
}

/// generated route for
/// [_i34.ResetPasswordPage]
class ResetPasswordRoute extends _i48.PageRouteInfo<void> {
  const ResetPasswordRoute({List<_i48.PageRouteInfo>? children})
    : super(ResetPasswordRoute.name, initialChildren: children);

  static const String name = 'ResetPasswordRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i34.ResetPasswordPage();
    },
  );
}

/// generated route for
/// [_i35.TeamLeaderboard]
class TeamLeaderBoardRoute extends _i48.PageRouteInfo<void> {
  const TeamLeaderBoardRoute({List<_i48.PageRouteInfo>? children})
    : super(TeamLeaderBoardRoute.name, initialChildren: children);

  static const String name = 'TeamLeaderBoardRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i35.TeamLeaderboard();
    },
  );
}

/// generated route for
/// [_i36.TempMappingScreen]
class TempMappingRoute extends _i48.PageRouteInfo<void> {
  const TempMappingRoute({List<_i48.PageRouteInfo>? children})
    : super(TempMappingRoute.name, initialChildren: children);

  static const String name = 'TempMappingRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i36.TempMappingScreen();
    },
  );
}

/// generated route for
/// [_i37.TemporaryCEAutoMappingPage]
class TemporaryCEAutoMappingRoute
    extends _i48.PageRouteInfo<TemporaryCEAutoMappingRouteArgs> {
  TemporaryCEAutoMappingRoute({
    _i51.Key? key,
    String username = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         TemporaryCEAutoMappingRoute.name,
         args: TemporaryCEAutoMappingRouteArgs(key: key, username: username),
         rawQueryParams: {'username': username},
         initialChildren: children,
       );

  static const String name = 'TemporaryCEAutoMappingRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<TemporaryCEAutoMappingRouteArgs>(
        orElse:
            () => TemporaryCEAutoMappingRouteArgs(
              username: queryParams.getString('username', ''),
            ),
      );
      return _i37.TemporaryCEAutoMappingPage(
        key: args.key,
        username: args.username,
      );
    },
  );
}

class TemporaryCEAutoMappingRouteArgs {
  const TemporaryCEAutoMappingRouteArgs({this.key, this.username = ''});

  final _i51.Key? key;

  final String username;

  @override
  String toString() {
    return 'TemporaryCEAutoMappingRouteArgs{key: $key, username: $username}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TemporaryCEAutoMappingRouteArgs) return false;
    return key == other.key && username == other.username;
  }

  @override
  int get hashCode => key.hashCode ^ username.hashCode;
}

/// generated route for
/// [_i38.TicketArchivePage]
class TicketArchiveRoute extends _i48.PageRouteInfo<void> {
  const TicketArchiveRoute({List<_i48.PageRouteInfo>? children})
    : super(TicketArchiveRoute.name, initialChildren: children);

  static const String name = 'TicketArchiveRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i38.TicketArchivePage();
    },
  );
}

/// generated route for
/// [_i39.TicketDetailsBreakdownScreen]
class TicketDetailsBreakdownRoute
    extends _i48.PageRouteInfo<TicketDetailsBreakdownRouteArgs> {
  TicketDetailsBreakdownRoute({
    _i49.Key? key,
    bool isFromTicketDetails = false,
    String ticketNo = '',
    String atmId = '',
    String? valueData = '',
    int flagStatus = -1,
    bool enableFlagIcon = true,
    String userId = '',
    String ceName = '',
    String lastUpdatedDate = '',
    List<_i48.PageRouteInfo>? children,
  }) : super(
         TicketDetailsBreakdownRoute.name,
         args: TicketDetailsBreakdownRouteArgs(
           key: key,
           isFromTicketDetails: isFromTicketDetails,
           ticketNo: ticketNo,
           atmId: atmId,
           valueData: valueData,
           flagStatus: flagStatus,
           enableFlagIcon: enableFlagIcon,
           userId: userId,
           ceName: ceName,
           lastUpdatedDate: lastUpdatedDate,
         ),
         rawQueryParams: {
           'isFromTicketDetails': isFromTicketDetails,
           'ticketNo': ticketNo,
           'atmId': atmId,
           'valueData': valueData,
           'flagStatus': flagStatus,
           'enableFlagIcon': enableFlagIcon,
           'userId': userId,
           'ceName': ceName,
           'lastUpdatedDate': lastUpdatedDate,
         },
         initialChildren: children,
       );

  static const String name = 'TicketDetailsBreakdownRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<TicketDetailsBreakdownRouteArgs>(
        orElse:
            () => TicketDetailsBreakdownRouteArgs(
              isFromTicketDetails: queryParams.getBool(
                'isFromTicketDetails',
                false,
              ),
              ticketNo: queryParams.getString('ticketNo', ''),
              atmId: queryParams.getString('atmId', ''),
              valueData: queryParams.optString('valueData', ''),
              flagStatus: queryParams.getInt('flagStatus', -1),
              enableFlagIcon: queryParams.getBool('enableFlagIcon', true),
              userId: queryParams.getString('userId', ''),
              ceName: queryParams.getString('ceName', ''),
              lastUpdatedDate: queryParams.getString('lastUpdatedDate', ''),
            ),
      );
      return _i39.TicketDetailsBreakdownScreen(
        key: args.key,
        isFromTicketDetails: args.isFromTicketDetails,
        ticketNo: args.ticketNo,
        atmId: args.atmId,
        valueData: args.valueData,
        flagStatus: args.flagStatus,
        enableFlagIcon: args.enableFlagIcon,
        userId: args.userId,
        ceName: args.ceName,
        lastUpdatedDate: args.lastUpdatedDate,
      );
    },
  );
}

class TicketDetailsBreakdownRouteArgs {
  const TicketDetailsBreakdownRouteArgs({
    this.key,
    this.isFromTicketDetails = false,
    this.ticketNo = '',
    this.atmId = '',
    this.valueData = '',
    this.flagStatus = -1,
    this.enableFlagIcon = true,
    this.userId = '',
    this.ceName = '',
    this.lastUpdatedDate = '',
  });

  final _i49.Key? key;

  final bool isFromTicketDetails;

  final String ticketNo;

  final String atmId;

  final String? valueData;

  final int flagStatus;

  final bool enableFlagIcon;

  final String userId;

  final String ceName;

  final String lastUpdatedDate;

  @override
  String toString() {
    return 'TicketDetailsBreakdownRouteArgs{key: $key, isFromTicketDetails: $isFromTicketDetails, ticketNo: $ticketNo, atmId: $atmId, valueData: $valueData, flagStatus: $flagStatus, enableFlagIcon: $enableFlagIcon, userId: $userId, ceName: $ceName, lastUpdatedDate: $lastUpdatedDate}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TicketDetailsBreakdownRouteArgs) return false;
    return key == other.key &&
        isFromTicketDetails == other.isFromTicketDetails &&
        ticketNo == other.ticketNo &&
        atmId == other.atmId &&
        valueData == other.valueData &&
        flagStatus == other.flagStatus &&
        enableFlagIcon == other.enableFlagIcon &&
        userId == other.userId &&
        ceName == other.ceName &&
        lastUpdatedDate == other.lastUpdatedDate;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      isFromTicketDetails.hashCode ^
      ticketNo.hashCode ^
      atmId.hashCode ^
      valueData.hashCode ^
      flagStatus.hashCode ^
      enableFlagIcon.hashCode ^
      userId.hashCode ^
      ceName.hashCode ^
      lastUpdatedDate.hashCode;
}

/// generated route for
/// [_i40.TicketDetailsPage]
class TicketDetailsPageRoute
    extends _i48.PageRouteInfo<TicketDetailsPageRouteArgs> {
  TicketDetailsPageRoute({
    _i51.Key? key,
    String ticketNo = "",
    String atmId = "",
    List<_i48.PageRouteInfo>? children,
  }) : super(
         TicketDetailsPageRoute.name,
         args: TicketDetailsPageRouteArgs(
           key: key,
           ticketNo: ticketNo,
           atmId: atmId,
         ),
         initialChildren: children,
       );

  static const String name = 'TicketDetailsPageRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TicketDetailsPageRouteArgs>(
        orElse: () => const TicketDetailsPageRouteArgs(),
      );
      return _i40.TicketDetailsPage(
        key: args.key,
        ticketNo: args.ticketNo,
        atmId: args.atmId,
      );
    },
  );
}

class TicketDetailsPageRouteArgs {
  const TicketDetailsPageRouteArgs({
    this.key,
    this.ticketNo = "",
    this.atmId = "",
  });

  final _i51.Key? key;

  final String ticketNo;

  final String atmId;

  @override
  String toString() {
    return 'TicketDetailsPageRouteArgs{key: $key, ticketNo: $ticketNo, atmId: $atmId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TicketDetailsPageRouteArgs) return false;
    return key == other.key &&
        ticketNo == other.ticketNo &&
        atmId == other.atmId;
  }

  @override
  int get hashCode => key.hashCode ^ ticketNo.hashCode ^ atmId.hashCode;
}

/// generated route for
/// [_i41.TicketForCmApprovalScreen]
class TicketForCmApprovalRoute
    extends _i48.PageRouteInfo<TicketForCmApprovalRouteArgs> {
  TicketForCmApprovalRoute({
    _i51.Key? key,
    dynamic raisedTicket,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         TicketForCmApprovalRoute.name,
         args: TicketForCmApprovalRouteArgs(
           key: key,
           raisedTicket: raisedTicket,
         ),
         initialChildren: children,
       );

  static const String name = 'TicketForCmApprovalRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TicketForCmApprovalRouteArgs>(
        orElse: () => const TicketForCmApprovalRouteArgs(),
      );
      return _i41.TicketForCmApprovalScreen(
        key: args.key,
        raisedTicket: args.raisedTicket,
      );
    },
  );
}

class TicketForCmApprovalRouteArgs {
  const TicketForCmApprovalRouteArgs({this.key, this.raisedTicket});

  final _i51.Key? key;

  final dynamic raisedTicket;

  @override
  String toString() {
    return 'TicketForCmApprovalRouteArgs{key: $key, raisedTicket: $raisedTicket}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TicketForCmApprovalRouteArgs) return false;
    return key == other.key && raisedTicket == other.raisedTicket;
  }

  @override
  int get hashCode => key.hashCode ^ raisedTicket.hashCode;
}

/// generated route for
/// [_i42.TicketHistoryPage]
class TicketHistoryPageRoute extends _i48.PageRouteInfo<void> {
  const TicketHistoryPageRoute({List<_i48.PageRouteInfo>? children})
    : super(TicketHistoryPageRoute.name, initialChildren: children);

  static const String name = 'TicketHistoryPageRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i42.TicketHistoryPage();
    },
  );
}

/// generated route for
/// [_i43.TicketHistoryScreen]
class TicketHistoryRoute extends _i48.PageRouteInfo<TicketHistoryRouteArgs> {
  TicketHistoryRoute({
    _i51.Key? key,
    String ticketNo = '',
    String atmId = '',
    String userId = '',
    String ceName = '',
    String lastUpdatedDate = '',
    bool isFromTicketDetails = false,
    String valueData = '',
    int flagStatus = 0,
    bool enableFlagIcon = false,
    List<_i48.PageRouteInfo>? children,
  }) : super(
         TicketHistoryRoute.name,
         args: TicketHistoryRouteArgs(
           key: key,
           ticketNo: ticketNo,
           atmId: atmId,
           userId: userId,
           ceName: ceName,
           lastUpdatedDate: lastUpdatedDate,
           isFromTicketDetails: isFromTicketDetails,
           valueData: valueData,
           flagStatus: flagStatus,
           enableFlagIcon: enableFlagIcon,
         ),
         rawQueryParams: {
           'ticketNo': ticketNo,
           'atmId': atmId,
           'userId': userId,
           'ceName': ceName,
           'lastUpdatedDate': lastUpdatedDate,
           'isFromTicketDetails': isFromTicketDetails,
           'valueData': valueData,
           'flagStatus': flagStatus,
           'enableFlagIcon': enableFlagIcon,
         },
         initialChildren: children,
       );

  static const String name = 'TicketHistoryRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<TicketHistoryRouteArgs>(
        orElse:
            () => TicketHistoryRouteArgs(
              ticketNo: queryParams.getString('ticketNo', ''),
              atmId: queryParams.getString('atmId', ''),
              userId: queryParams.getString('userId', ''),
              ceName: queryParams.getString('ceName', ''),
              lastUpdatedDate: queryParams.getString('lastUpdatedDate', ''),
              isFromTicketDetails: queryParams.getBool(
                'isFromTicketDetails',
                false,
              ),
              valueData: queryParams.getString('valueData', ''),
              flagStatus: queryParams.getInt('flagStatus', 0),
              enableFlagIcon: queryParams.getBool('enableFlagIcon', false),
            ),
      );
      return _i43.TicketHistoryScreen(
        key: args.key,
        ticketNo: args.ticketNo,
        atmId: args.atmId,
        userId: args.userId,
        ceName: args.ceName,
        lastUpdatedDate: args.lastUpdatedDate,
        isFromTicketDetails: args.isFromTicketDetails,
        valueData: args.valueData,
        flagStatus: args.flagStatus,
        enableFlagIcon: args.enableFlagIcon,
      );
    },
  );
}

class TicketHistoryRouteArgs {
  const TicketHistoryRouteArgs({
    this.key,
    this.ticketNo = '',
    this.atmId = '',
    this.userId = '',
    this.ceName = '',
    this.lastUpdatedDate = '',
    this.isFromTicketDetails = false,
    this.valueData = '',
    this.flagStatus = 0,
    this.enableFlagIcon = false,
  });

  final _i51.Key? key;

  final String ticketNo;

  final String atmId;

  final String userId;

  final String ceName;

  final String lastUpdatedDate;

  final bool isFromTicketDetails;

  final String valueData;

  final int flagStatus;

  final bool enableFlagIcon;

  @override
  String toString() {
    return 'TicketHistoryRouteArgs{key: $key, ticketNo: $ticketNo, atmId: $atmId, userId: $userId, ceName: $ceName, lastUpdatedDate: $lastUpdatedDate, isFromTicketDetails: $isFromTicketDetails, valueData: $valueData, flagStatus: $flagStatus, enableFlagIcon: $enableFlagIcon}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TicketHistoryRouteArgs) return false;
    return key == other.key &&
        ticketNo == other.ticketNo &&
        atmId == other.atmId &&
        userId == other.userId &&
        ceName == other.ceName &&
        lastUpdatedDate == other.lastUpdatedDate &&
        isFromTicketDetails == other.isFromTicketDetails &&
        valueData == other.valueData &&
        flagStatus == other.flagStatus &&
        enableFlagIcon == other.enableFlagIcon;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      ticketNo.hashCode ^
      atmId.hashCode ^
      userId.hashCode ^
      ceName.hashCode ^
      lastUpdatedDate.hashCode ^
      isFromTicketDetails.hashCode ^
      valueData.hashCode ^
      flagStatus.hashCode ^
      enableFlagIcon.hashCode;
}

/// generated route for
/// [_i44.TicketRemarkHistory]
class TicketRemarkHistoryRoute
    extends _i48.PageRouteInfo<TicketRemarkHistoryRouteArgs> {
  TicketRemarkHistoryRoute({
    _i51.Key? key,
    String ticketNo = "",
    String atmId = "",
    List<_i48.PageRouteInfo>? children,
  }) : super(
         TicketRemarkHistoryRoute.name,
         args: TicketRemarkHistoryRouteArgs(
           key: key,
           ticketNo: ticketNo,
           atmId: atmId,
         ),
         initialChildren: children,
       );

  static const String name = 'TicketRemarkHistoryRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TicketRemarkHistoryRouteArgs>(
        orElse: () => const TicketRemarkHistoryRouteArgs(),
      );
      return _i44.TicketRemarkHistory(
        key: args.key,
        ticketNo: args.ticketNo,
        atmId: args.atmId,
      );
    },
  );
}

class TicketRemarkHistoryRouteArgs {
  const TicketRemarkHistoryRouteArgs({
    this.key,
    this.ticketNo = "",
    this.atmId = "",
  });

  final _i51.Key? key;

  final String ticketNo;

  final String atmId;

  @override
  String toString() {
    return 'TicketRemarkHistoryRouteArgs{key: $key, ticketNo: $ticketNo, atmId: $atmId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TicketRemarkHistoryRouteArgs) return false;
    return key == other.key &&
        ticketNo == other.ticketNo &&
        atmId == other.atmId;
  }

  @override
  int get hashCode => key.hashCode ^ ticketNo.hashCode ^ atmId.hashCode;
}

/// generated route for
/// [_i45.TicketScreen]
class AllTicketsRoute extends _i48.PageRouteInfo<void> {
  const AllTicketsRoute({List<_i48.PageRouteInfo>? children})
    : super(AllTicketsRoute.name, initialChildren: children);

  static const String name = 'AllTicketsRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return _i45.TicketScreen();
    },
  );
}

/// generated route for
/// [_i46.UpdatePasswordPage]
class UpdatePasswordRoute extends _i48.PageRouteInfo<void> {
  const UpdatePasswordRoute({List<_i48.PageRouteInfo>? children})
    : super(UpdatePasswordRoute.name, initialChildren: children);

  static const String name = 'UpdatePasswordRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i46.UpdatePasswordPage();
    },
  );
}

/// generated route for
/// [_i47.VideoGuidelinePage]
class VideoGuidelineRoute extends _i48.PageRouteInfo<void> {
  const VideoGuidelineRoute({List<_i48.PageRouteInfo>? children})
    : super(VideoGuidelineRoute.name, initialChildren: children);

  static const String name = 'VideoGuidelineRoute';

  static _i48.PageInfo page = _i48.PageInfo(
    name,
    builder: (data) {
      return const _i47.VideoGuidelinePage();
    },
  );
}
