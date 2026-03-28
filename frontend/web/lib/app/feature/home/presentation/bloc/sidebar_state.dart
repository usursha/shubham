part of 'sidebar_bloc.dart';

class SidebarState extends StateWrapper {
  final String selectedTab;
  final GlobalKey<AutoRouterState> innerRouterKey;
  const SidebarState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.selectedTab = '',
    required this.innerRouterKey,
  });

  @override
  List<Object?> get props => [status, errorMsg, selectedTab, innerRouterKey];

  SidebarState copyWith({
    BlocStatus? status,
    String? errorMsg,
    String? selectedTab,
    GlobalKey<AutoRouterState>? innerRouterKey,
  }) {
    return SidebarState(
        status: status ?? super.status,
        errorMsg: errorMsg ?? '',
        selectedTab: selectedTab ?? this.selectedTab,
        innerRouterKey: innerRouterKey ?? this.innerRouterKey);
  }
}
