// import 'package:frm_hitachi/config/consts/app_images.dart';
// import 'package:frm_hitachi/config/consts/app_strings.dart';
// import 'package:frm_hitachi/core/common_ui/app_navigation_sidebar/app_navigation_sidebar.dart';
// import 'package:frm_hitachi/core/common_ui/models/trailing_item.dart';
// import 'package:frm_hitachi/core/enums/feature_type.dart';
// import 'package:frm_hitachi/core/enums/user_type.dart';
// import 'package:frm_hitachi/features/splash/domain/entities/userdetails_entity.dart';
//
// class FeatureManager {
//   factory FeatureManager() => _instance;
//   static final FeatureManager _instance = FeatureManager._internal();
//   FeatureManager._internal();
//
//   // List of all navigation items
//   final List<AppNavigationItem> _allAppNavigationItems = [
//     AppNavigationItem(
//       id: FeatureType.kDashboard,
//       iconPath: AppSvgImages.dashboard,
//       selectedIcon: AppSvgImages.dashboardFilled,
//       label: AppStrings.dashboard,
//       requiredRoles: [
//         UserType.bankadmin,
//         UserType.bankuser,
//       ],
//     ),
//     // AppNavigationItem(
//     //   id: FeatureType.kOnboarding,
//     //   iconPath: AppSvgImages.handshake,
//     //   selectedIcon: AppSvgImages.handshakeFilled,
//     //   label: AppStrings.onboarding,
//     //   requiredRoles: [UserType.sysadmin],
//     //   subMenuItems: [
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kOnboarding,
//     //       id: FeatureType.kAddBankOnboarding,
//     //       label: AppStrings.addBank,
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kOnboarding,
//     //       id: FeatureType.kBankOnboarding,
//     //       label: AppStrings.listofOnboardedBank,
//     //       requiredRoles: [UserType.sysadmin],
//     //       trailingItems: [
//     //         const TrailingItem(title: AppStrings.add),
//     //         const TrailingItem(title: AppStrings.view),
//     //         const TrailingItem(title: AppStrings.edit),
//     //         const TrailingItem(title: AppStrings.delete),
//     //         const TrailingItem(title: AppStrings.viewlogs),
//     //       ],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kOnboarding,
//     //       id: FeatureType.kAddAggregatorOnboarding,
//     //       label: AppStrings.addAggregator,
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kOnboarding,
//     //       id: FeatureType.kAggregatorOnboarding,
//     //       label: AppStrings.listofOnboardedAggregator,
//     //       requiredRoles: [UserType.sysadmin],
//     //       trailingItems: [
//     //         const TrailingItem(title: AppStrings.add),
//     //         const TrailingItem(title: AppStrings.view),
//     //         const TrailingItem(title: AppStrings.edit),
//     //         const TrailingItem(title: AppStrings.delete),
//     //         const TrailingItem(title: AppStrings.viewlogs),
//     //       ],
//     //     ),
//     //   ],
//     // ),
//     // AppNavigationItem(
//     //   id: FeatureType.kUserModule,
//     //   iconPath: AppSvgImages.twoPersons,
//     //   selectedIcon: AppSvgImages.twoPersonsFilled,
//     //   label: AppStrings.userModule,
//     //   requiredRoles: [UserType.sysadmin],
//     //   subMenuItems: [
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kPasswordPolicy,
//     //       id: FeatureType.kAddPasswordPolicy,
//     //       label: AppStrings.passwordPolicy,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kAddPasswordPolicy,
//     //           label: AppStrings.addPasswordPolicy,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kPasswordPolicy,
//     //           label: AppStrings.existingPolicies,
//     //           requiredRoles: [UserType.sysadmin],
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kPasswordPolicy,
//     //       id: FeatureType.kAddGroupManagement,
//     //       label: AppStrings.groupManagement,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kAddGroupManagement,
//     //           label: AppStrings.addGroup,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kGroupManagement,
//     //           label: AppStrings.existingGroups,
//     //           requiredRoles: [UserType.sysadmin],
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kPasswordPolicy,
//     //       id: FeatureType.kAddAccessManagement,
//     //       label: AppStrings.accessManagement,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kAddAccessManagement,
//     //           label: AppStrings.createNewAccess,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kAccessManagement,
//     //           label: AppStrings.accessManagement,
//     //           requiredRoles: [UserType.sysadmin],
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kPasswordPolicy,
//     //       id: FeatureType.kAddUserManagement,
//     //       label: AppStrings.userManagement,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kAddUserManagement,
//     //           label: AppStrings.addUser,
//     //           requiredRoles: [UserType.bankadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kUserManagement,
//     //           label: AppStrings.existingUsers,
//     //           requiredRoles: [UserType.bankadmin],
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.bankadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kPasswordPolicy,
//     //       id: FeatureType.kAuditLogs,
//     //       label: AppStrings.auditLogs,
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kPasswordPolicy,
//     //       id: FeatureType.kAddUserLinking,
//     //       label: AppStrings.userLinking,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kAddUserLinking,
//     //           label: AppStrings.createNewUserLinking,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kPasswordPolicy,
//     //           id: FeatureType.kUserLinking,
//     //           label: AppStrings.existingLinkedUsers,
//     //           requiredRoles: [UserType.sysadmin],
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.bankadmin],
//     //     ),
//     //   ],
//     // ),
//     // AppNavigationItem(
//     //   id: FeatureType.kParameters,
//     //   iconPath: AppSvgImages.cube3d,
//     //   selectedIcon: AppSvgImages.cube3dFilled,
//     //   label: AppStrings.parameters,
//     //   requiredRoles: [UserType.sysadmin],
//     //   subMenuItems: [
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kMerchantCategoryCode,
//     //       id: FeatureType.kAddMerchantCategoryCode,
//     //       label: AppStrings.merchantCategoryCode,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kAddMerchantCategoryCode,
//     //           label: AppStrings.createNewMCC,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kMerchantCategoryCode,
//     //           label: AppStrings.existingMCC,
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kMerchantCategoryCode,
//     //       id: FeatureType.kAddCurrencyMaster,
//     //       label: AppStrings.currencyMaster,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kAddCurrencyMaster,
//     //           label: AppStrings.addNewCurrency,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kCurrencyMaster,
//     //           label: AppStrings.existingCurrencies,
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kMerchantCategoryCode,
//     //       id: FeatureType.kAddPincodeMaster,
//     //       label: AppStrings.pinCodeMaster,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kAddPincodeMaster,
//     //           label: AppStrings.addNewPinCode,
//     //           requiredRoles: [
//     //             UserType.sysadmin,
//     //           ],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kPincodeMaster,
//     //           label: AppStrings.existingPinCodes,
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //           requiredRoles: [
//     //             UserType.sysadmin,
//     //           ],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kMerchantCategoryCode,
//     //       id: FeatureType.kAddCardBlacklisting,
//     //       label: AppStrings.cardBlacklisting,
//     //       subMenuItems: [
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kAddCardBlacklisting,
//     //           label: AppStrings.blacklistNewCard,
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //         AppSubMenuNavigationItem(
//     //           parentId: FeatureType.kMerchantCategoryCode,
//     //           id: FeatureType.kCardBlacklisting,
//     //           label: AppStrings.existingBlacklistedCards,
//     //           trailingItems: [
//     //             const TrailingItem(title: AppStrings.add),
//     //             const TrailingItem(title: AppStrings.view),
//     //             const TrailingItem(title: AppStrings.edit),
//     //             const TrailingItem(title: AppStrings.delete),
//     //             const TrailingItem(title: AppStrings.viewlogs),
//     //           ],
//     //           requiredRoles: [UserType.sysadmin],
//     //         ),
//     //       ],
//     //       requiredRoles: [UserType.sysadmin],
//     //     ),
//     //   ],
//     // ),
//     AppNavigationItem(
//         id: FeatureType.kRiskRuleMaintenance,
//         iconPath: AppSvgImages.warnShield,
//         selectedIcon: AppSvgImages.warnShield,
//         label: AppStrings.ruleList,
//         requiredRoles: [
//           UserType.bankadmin,
//         ],
//         subMenuItems: [
//           AppSubMenuNavigationItem(
//             parentId: FeatureType.kRiskRuleMaintenance,
//             id: FeatureType.kRiskRuleMaintenance,
//             label: AppStrings.ruleList,
//             requiredRoles: [UserType.sysadmin, UserType.aggregatoradmin, UserType.bankadmin],
//           ),
//           AppSubMenuNavigationItem(
//             parentId: FeatureType.kRiskRuleMaintenance,
//             id: FeatureType.kRiskRuleEfficiency,
//             label: AppStrings.riskRuleEfficiency,
//             requiredRoles: [UserType.sysadmin, UserType.aggregatoradmin, UserType.bankadmin],
//           ),
//           AppSubMenuNavigationItem(
//             parentId: FeatureType.kRiskRuleMaintenance,
//             id: FeatureType.kRuleConfig,
//             label: AppStrings.ruleConfig,
//             requiredRoles: [UserType.sysadmin, UserType.aggregatoradmin, UserType.bankadmin],
//           ),
//         ]),
//     AppNavigationItem(
//       id: FeatureType.kCaseManagement,
//       iconPath: AppSvgImages.caseFile,
//       selectedIcon: AppSvgImages.caseFile,
//       label: AppStrings.caseManagement,
//       requiredRoles: [UserType.bankadmin],
//       subMenuItems: [
//         AppSubMenuNavigationItem(
//           parentId: FeatureType.kCaseManagement,
//           id: FeatureType.kCaseManagement,
//           label: AppStrings.caseDashboard,
//           requiredRoles: [UserType.bankadmin],
//         ),
//         AppSubMenuNavigationItem(
//           parentId: FeatureType.kCaseManagement,
//           id: FeatureType.kCaseIDCreation,
//           label: AppStrings.caseIDHeader,
//           requiredRoles: [UserType.bankadmin],
//         ),
//         AppSubMenuNavigationItem(
//           parentId: FeatureType.kCaseManagement,
//           id: FeatureType.kCaseSimulation,
//           label: AppStrings.caseSimuation,
//           requiredRoles: [UserType.bankadmin],
//         ),
//         AppSubMenuNavigationItem(
//           parentId: FeatureType.kCaseManagement,
//           id: FeatureType.kMyCases,
//           label: AppStrings.myCases,
//           requiredRoles: [UserType.bankadmin],
//         ),
//         AppSubMenuNavigationItem(
//           parentId: FeatureType.kCaseManagement,
//           id: FeatureType.kSearchCases,
//           label: AppStrings.searchCases,
//           requiredRoles: [UserType.bankadmin],
//         ),
//         // AppSubMenuNavigationItem(
//         //   parentId: FeatureType.kCaseManagement,
//         //   id: FeatureType.kCaseAssignmentToRiskAnalyst,
//         //   label: AppStrings.caseAssignmentToRiskAnalyst,
//         //   requiredRoles: [UserType.bankadmin],
//         // ),
//         AppSubMenuNavigationItem(
//           parentId: FeatureType.kCaseManagement,
//           id: FeatureType.kCaseReport,
//           label: AppStrings.caseReport,
//           requiredRoles: [UserType.bankadmin],
//         ),
//       ],
//     ),
//     // AppNavigationItem(
//     //   id: FeatureType.kReport,
//     //   iconPath: AppSvgImages.barChart,
//     //   selectedIcon: AppSvgImages.barChart,
//     //   label: AppStrings.report,
//     //   requiredRoles: [UserType.bankadmin],
//     //   subMenuItems: [
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kTransactionReport,
//     //       id: FeatureType.kTransactionReport,
//     //       label: AppStrings.transactionReport,
//     //       requiredRoles: [UserType.bankadmin],
//     //     ),
//     //     AppSubMenuNavigationItem(
//     //       parentId: FeatureType.kTransactionReport,
//     //       id: FeatureType.kRuleTransactionReport,
//     //       label: AppStrings.ruleTransactionReport,
//     //       requiredRoles: [UserType.bankadmin],
//     //     ),
//     //   ],
//     // ),
//     // AppNavigationItem(
//     //   id: FeatureType.kReleaseTransaction,
//     //   iconPath: AppSvgImages.forwardBackwardArrow,
//     //   selectedIcon: AppSvgImages.forwardBackwardArrow,
//     //   label: AppStrings.releaseTransaction,
//     //   requiredRoles: [UserType.bankadmin],
//     // ),
//     // AppNavigationItem(
//     //   id: FeatureType.kTransactionSearch,
//     //   iconPath: AppSvgImages.listMagnifyingGlass,
//     //   selectedIcon: AppSvgImages.listMagnifyingGlassFilled,
//     //   label: AppStrings.searchTransaction,
//     //   requiredRoles: [UserType.bankadmin],
//     // ),
//   ];
//
//   // Function to get the accessible destinations based on user type
//   List<AppNavigationItem> getAccessibleDestinations(UserType currentUserType) {
//     // Common destination (always visible)
//     List<AppNavigationItem> destinations = [];
//     // Filter items based on currentUserType
//     // If the user is an admin, they get access to all items
//     if (currentUserType == UserType.sysadmin) {
//       // Add all navigation items for admin
//       destinations.addAll(_allAppNavigationItems.map((item) => AppNavigationItem(
//             id: item.id,
//             iconPath: item.iconPath,
//             selectedIcon: item.selectedIcon,
//             label: item.label,
//             subMenuItems: item.subMenuItems,
//             requiredRoles: item.requiredRoles,
//           )));
//     } else {
//       // For non-admin users, filter items that match their role
//       destinations.addAll(_allAppNavigationItems.where((item) {
//         return item.requiredRoles.contains(currentUserType);
//       }).map((item) {
//         // Filter submenu items based on required roles
//         List<AppSubMenuNavigationItem>? accessibleSubMenuItems = item.subMenuItems?.where((subMenu) {
//           return subMenu.requiredRoles.contains(currentUserType);
//         }).toList();
//
//         return AppNavigationItem(
//           id: item.id,
//           iconPath: item.iconPath,
//           selectedIcon: item.selectedIcon,
//           label: item.label,
//           subMenuItems: accessibleSubMenuItems,
//           requiredRoles: item.requiredRoles,
//         );
//       }));
//     }
//
//     return destinations;
//   }
//
//   // get the accessible destinations based on the backend access map
//   List<AppNavigationItem> getAccessibleDestinationsMap(Map<String, AccessValueEntity>? access) {
//     // List to hold the filtered navigation items based on backend access
//     List<AppNavigationItem> destinations = [];
//
//     // Check each navigation item
//     for (var item in _allAppNavigationItems) {
//       // Check if the current user has access to the main item
//       if (access?[item.id.value] != null) {
//         // Add the main navigation item
//         List<AppSubMenuNavigationItem>? accessibleSubMenuItems;
//
//         // If there are sub-menu items, filter them based on the access map
//         if (item.subMenuItems != null) {
//           accessibleSubMenuItems = item.subMenuItems?.where((subMenu) {
//             return access?[subMenu.id.value] != null;
//           }).toList();
//
//           // if (accessibleSubMenuItems != null) {
//           //   for (int i = 0; i < accessibleSubMenuItems.length; i++) {
//           //     if (access?[item.id.value] != null) {
//           //       accessibleSubMenuItems[i]
//           //           .updatePermission(access![item.id.value]!);
//           //     }
//           //   }
//           // }
//
//           if (accessibleSubMenuItems != null) {
//             for (int i = 0; i < accessibleSubMenuItems.length; i++) {
//               var subMenuAccess = access?[accessibleSubMenuItems[i].id.value];
//               if (subMenuAccess != null) {
//                 accessibleSubMenuItems[i].updatePermission(subMenuAccess);
//               }
//             }
//           }
//         }
//
//         // Add the navigation item with its accessible submenu items
//         destinations.add(AppNavigationItem(
//           id: item.id,
//           iconPath: item.iconPath,
//           selectedIcon: item.selectedIcon,
//           label: item.label,
//           subMenuItems: accessibleSubMenuItems,
//           requiredRoles: item.requiredRoles,
//         ));
//       }
//     }
//
//     return destinations;
//   }
//
//   // this method is for internal_use only
//   List<AppNavigationItem> get getMenuList => _allAppNavigationItems;
// }
