import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';
import 'package:ops360/app/core/routing/auto_route.dart';
import 'package:ops360/app/feature/atm_details/data/data_source/atm_details_data_source.dart';
import 'package:ops360/app/feature/atm_details/data/repository/atm_details_repository_impl.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_filter_data.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_image_details_remark_dates_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_image_details_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_image_list.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_mtd_uptime_chart_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_ticket_raised_chart_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_atm_details_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/old_image_video_usecase.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/status_and_down_time_uc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details_status_chart_bloc/atm_details_status_chart_bloc.dart';
import 'package:ops360/app/feature/atm_wise_report/data/data_sources/atm_wise_report_rds.dart';
import 'package:ops360/app/feature/atm_wise_report/data/repositories/atm_wise_report_repo_impl.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/repositories/atm_wise_report_repo.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_bulkdownload_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_download_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_filter_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_list_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_search_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/presentation/bloc/atm_wise_report/atm_wise_report_bloc.dart';
import 'package:ops360/app/feature/bulk_mapping/data/data_sources/bulk_mapping_detasource.dart';
import 'package:ops360/app/feature/bulk_mapping/data/repositories/bulk_mapping_repo_impl.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_all_ce_user_list_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_assign_atms_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_exited_ce_details_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_filter_data_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_filter_data_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_get_atms_distance_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_get_unmapped_atms_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/bloc/bulk_mapping_bloc.dart';
import 'package:ops360/app/feature/ce_mapping/data/data_source/ce_mapping_data_source.dart';
import 'package:ops360/app/feature/ce_mapping/data/repository/ce_mapping_repository_impl.dart';
import 'package:ops360/app/feature/ce_mapping/domain/repository/ce_mapping_repository.dart';
import 'package:ops360/app/feature/ce_mapping/domain/use_cases/ce_list_load_usecase.dart';
import 'package:ops360/app/feature/ce_mapping/presentation/bloc/ce_mapping_bloc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/data_sources/ce_permanent_mapping_rds.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/repositories/ce_permanent_mapping_repo_impl.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/repositories/ce_permanent_mapping_repo.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_data_ce_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_exited_list_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_filter_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_primary_ce_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_secondary_ce_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_submit_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';
import 'package:ops360/app/feature/ce_temp_mapping/data/data_source/ce_temp_mapping_data_source.dart';
import 'package:ops360/app/feature/ce_temp_mapping/domain/repository/ce_temp_mapping_repository.dart';
import 'package:ops360/app/feature/ce_wise_report/data/data_sources/ce_wise_report_rds.dart';
import 'package:ops360/app/feature/ce_wise_report/data/repositories/ce_wise_report_repo_impl.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/repositories/ce_wise_report_repo.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_data_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_date_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_download_data_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_export_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_filter_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_search_data_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/presentation/bloc/ticket_archive/ce_wise_report_bloc.dart';
import 'package:ops360/app/feature/dashbboard/data/data_sources/dashboard_datasource.dart';
import 'package:ops360/app/feature/dashbboard/data/repo_impl/dashboard_repo_impl.dart';
import 'package:ops360/app/feature/dashbboard/domain/repositorys/dashboard_repository.dart';
import 'package:ops360/app/feature/dashbboard/domain/use_cases/dashboard_usecase.dart';
import 'package:ops360/app/feature/down_tickets_report/data/datasources/down_tickets_report_data_source.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/repositories/down_tickets_report_repository.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/export_down_tickets_report_uc.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/get_down_ticket_reports.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/get_down_tickets_report_filter.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/get_down_tickets_report_search_data_uc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/repository/expiring_temp_mapping_repository_impl.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/source/temp_mapping_resource.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/repository/temp_mapping_repository.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/active_leaves_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/extend_mapping_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/get_filters_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/get_mapped_atm_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/get_reset_mapping_resons_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/reset_mapping_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/upcomming_leaves_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/reset_mapping_bloc/reset_mapping_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/temp_mapping_bloc/temp_mapping_bloc_bloc.dart';
import 'package:ops360/app/feature/index_of_atm/data/data_sources/index_of_atm_data_source.dart';
import 'package:ops360/app/feature/index_of_atm/data/repositories/index_of_atm_repo_impl.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_all_atm_list_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_ce_count_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_machines_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_mtd_uptime_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_target_mtd_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_ticket_raised_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_download_csv_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_download_excel_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_filter_data_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_get_search_list_uc.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm/index_of_atm_bloc.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm_charts/index_of_atm_charts_bloc.dart';
import 'package:ops360/app/feature/index_of_ce/data/datasources/index_of_ce_data_source.dart';
import 'package:ops360/app/feature/index_of_ce/data/repositories/index_of_ce_repository_impl.dart';
import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_ce_machine_up_down_count.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_ce_wise_mtd_uptime.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_index_of_ces_search_data_uc.dart';
import 'package:ops360/app/feature/index_of_tickets/data/data_sources/index_of_tickets_rds.dart';
import 'package:ops360/app/feature/index_of_tickets/data/repositories/index_of_tickets_repo_impl.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/repositories/index_of_tickets_repo.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/use_cases/index_of_ticket_search_suggestion_uc.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/use_cases/index_of_tickets_list_uc.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/bloc/index_of_tickets_list/index_of_tickets_list_bloc.dart';
import 'package:ops360/app/feature/language/data/datasources/language_data_source.dart';
import 'package:ops360/app/feature/language/data/repositories/language_repository_impl.dart';
import 'package:ops360/app/feature/language/domain/repositories/language_repository.dart';
import 'package:ops360/app/feature/language/domain/usecases/get_langauge_usecase.dart';
import 'package:ops360/app/feature/language/domain/usecases/get_translations_usecase.dart';
import 'package:ops360/app/feature/language/presentation/bloc/language/language_bloc.dart';
import 'package:ops360/app/feature/leader_board/data/data_sources/leader_board_datasource.dart';
import 'package:ops360/app/feature/leader_board/data/repo_impl/leader_board_repo_impl.dart';
import 'package:ops360/app/feature/leader_board/domain/repositories/leader_board_repository.dart';
import 'package:ops360/app/feature/leader_board/domain/use_cases/leader_board_usecase.dart';
import 'package:ops360/app/feature/login/data/data_source/login_data_source.dart';
import 'package:ops360/app/feature/login/data/repo/login_repo_impl.dart';
import 'package:ops360/app/feature/login/domain/repo/login_repository.dart';
import 'package:ops360/app/feature/login/domain/use_cases/login_usecase.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/data/data_sources/my_scorecard_rds.dart';
import 'package:ops360/app/feature/my_scorecard/data/repositories/my_scorecard_repo_impl.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_filter_items_uc.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_list_uc.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/total_team_members_uc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_filter/scorecard_filter_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_list/scorecard_list_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/team_size/team_size_bloc.dart';
import 'package:ops360/app/feature/notification/data/datasources/notification_data_source.dart';
import 'package:ops360/app/feature/notification/data/repositories/notification_repository_impl.dart';
import 'package:ops360/app/feature/notification/domain/repositories/notification_repository.dart';
import 'package:ops360/app/feature/notification/domain/usecases/get_notification_count_uc.dart';
import 'package:ops360/app/feature/notification/domain/usecases/get_notification_filters_uc.dart';
import 'package:ops360/app/feature/notification/domain/usecases/get_notification_search_suggestions_uc.dart';
import 'package:ops360/app/feature/notification/domain/usecases/get_notification_uc.dart';
import 'package:ops360/app/feature/profile/data/datasources/profile_data_source.dart';
import 'package:ops360/app/feature/profile/data/repositories/profile_repository_impl.dart';
import 'package:ops360/app/feature/profile/domain/repositories/profile_repository.dart';
import 'package:ops360/app/feature/profile/domain/use_cases/profile_uc.dart';
import 'package:ops360/app/feature/profile/domain/usecases/delete_profile_pic.dart';
import 'package:ops360/app/feature/profile/domain/usecases/get_privacy_policy_uc.dart';
import 'package:ops360/app/feature/profile/domain/usecases/login_update_password_uc.dart';
import 'package:ops360/app/feature/profile/domain/usecases/update_password_uc.dart';
import 'package:ops360/app/feature/profile/domain/usecases/upload_profile_pic.dart';
import 'package:ops360/app/feature/team_leaderboard/data/data_sources/team_leaderboard_rds.dart';
import 'package:ops360/app/feature/team_leaderboard/data/repositories/team_leaderboard_repo_impl.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/repositories/team_leaderboard_repo.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/use_cases/team_lb_filter_uc.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/use_cases/team_lb_list_uc.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/use_cases/team_lb_search_filter_uc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/search_filter/search_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/datasources/temporary_auto_mapping_data_source.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/repositories/temporary_auto_mapping_repository_impl.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/repositories/temporary_auto_mapping_repository.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/usecases/get_atms_for_temporary_auto_mapping_uc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/usecases/get_ces_for_temporary_auto_mapping_uc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/usecases/get_filters_for_temporary_auto_mapping_uc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/usecases/get_on_leave_ce_details_for_temporary_auto_mapping_uc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/usecases/submit_ces_for_temporary_auto_mapping_uc.dart';
import 'package:ops360/app/feature/ticket_archive/domain/repositories/ticket_archive_repo.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/modify_ce_mapping_data_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/modify_ce_mapping_primary_ce_uc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/modify_ce_mapping_secondary_ce_uc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/modify_ce_mapping/modify_ce_mapping_bloc.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/data/repo_impl/manual_assigned_ce_repo_impl.dart';
import 'package:ops360/app/feature/ticket_archive/data/data_sources/ticket_archive_rds.dart';
import 'package:ops360/app/feature/ticket_archive/data/repositories/ticket_archive_repo_impl.dart';
import 'package:ops360/app/feature/ticket_archive/domain/repositories/ticket_archive_repo.dart';
import 'package:ops360/app/feature/ticket_archive/domain/use_cases/ticket_archive_download_data_uc.dart';
import 'package:ops360/app/feature/ticket_archive/domain/use_cases/ticket_archive_uc.dart';
import 'package:ops360/app/feature/ticket_archive/presentation/bloc/ticket_archive/ticket_archive_bloc.dart';
import 'package:ops360/app/feature/ticket_details_page/data/data_sources/ticket_details_rds.dart';
import 'package:ops360/app/feature/ticket_details_page/data/repositories/ticket_details_repo_impl.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/allocation_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/atm_location_details_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/broad_category_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/comment_eta_by_cm_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/customer_remark_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/gallery_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/mtd_uptime_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/sub_call_type_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/ticket_details_downtime_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/ticket_details_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/ticket_remark_history_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/data_source/ticket_details_tab_data_source.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/repository/ticket_details_tab_repository_impl.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/repository/ticket_details_tab_repository.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/use_cases/ticket_details_tab_usecase.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_bloc.dart';
import 'package:ops360/app/feature/ticket_history_page/data/data_sources/ticket_history_rds.dart';
import 'package:ops360/app/feature/ticket_history_page/data/repositories/ticket_history_repo_impl.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/repositories/ticket_history_repo.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/use_cases/ticket_history_list_uc.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/use_cases/ticket_history_search_uc.dart';
import 'package:ops360/app/feature/ticket_history_page/presentation/bloc/ticket_history_list/ticket_history_list_bloc.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/data_source/users_list_data_source.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/repo/user_List_repository.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/use_cases/user_list_usecase.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_bloc.dart';

import '../../feature/atm_details/domain/use_cases/get_ticket_filters_usecase.dart';
import '../../feature/atm_details/domain/use_cases/get_ticket_response.dart';
import '../../feature/atm_details/domain/use_cases/get_ticket_search_list_uc.dart';
import '../../feature/ce_temp_mapping/data/repo_impl/ce_temp_mapping_repo_impl.dart';
import '../../feature/ce_temp_mapping/domain/use_cases/manual_assigned_ce_usecase.dart';
import '../../feature/ce_temp_mapping/presentation/bloc/ce_temp_mapping_bloc.dart';
import '../../feature/dashbboard/presentation/bloc/dashboard_bloc.dart';
import '../../feature/down_tickets_report/data/repositories/down_ticket_repository_impl.dart';
import '../../feature/index_of_ce/domain/usecases/get_atm_txn_summary.dart';
import '../../feature/index_of_ce/domain/usecases/get_ce_atm_list.dart';
import '../../feature/index_of_ce/domain/usecases/get_ce_atm_search_data.dart';
import '../../feature/index_of_ce/domain/usecases/get_ce_filters_uc.dart';
import '../../feature/index_of_ce/domain/usecases/get_ce_summary.dart';
import '../../feature/index_of_ce/domain/usecases/get_index_of_ces_uc.dart';
import '../../feature/index_of_ce/domain/usecases/get_transaction_last_updated_datetime_uc.dart';
import '../../feature/leader_board/presentation/bloc/leaderboard/leader_board_bloc.dart';
import '../../feature/profile/presentation/bloc/profile/profile_bloc.dart';
import '../../feature/temporary_mapping/manual_assigned/data/data_source/manual_assigned_ce_data_source.dart';
import '../../feature/temporary_mapping/manual_assigned/domain/repository/manual_assigned_ce_mapping_repository.dart';
import '../../feature/temporary_mapping/manual_assigned/domain/use_cases/manual_assigned_ce_usecase.dart';
import '../../feature/temporary_mapping/manual_assigned/presentation/bloc/manual_assigned_ce_bloc.dart';
import '../../feature/user_bulk_upload/data/repo_impl/users_list_repo_impl.dart';
import '../internet_connection/network_manager.dart';

final serviceLocator = GetIt.instance;

void setUpLocator() {
  serviceLocator.registerFactory(() => InternetBloc());
  serviceLocator.registerFactory(() => const CMSideBarWidget());
  serviceLocator.registerSingleton<AppRouter>(AppRouter());

  ///Bloc
  serviceLocator.registerFactory(
    () => LoginBloc(loginUseCase: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => CeMappingBloc(ceListLoadUseCase: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => AtmDetailsBloc(
        getTicketFiltersUC: serviceLocator(),
        getTicketResponseUC: serviceLocator(),
        getATMTicketsSearchList: serviceLocator(),
        imageVideoUseCaseOld: serviceLocator(),
        getAtmDetailsUC: serviceLocator(),
        getADGalleryFilterDataUC: serviceLocator(),
        getADGalleryImageDetailsRemarksDatesUC: serviceLocator(),
        getADGalleryImageDetailsUC: serviceLocator(),
        getADGalleryImageListUC: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => TicketDetailsTabBloc(ticketDetailsTabUseCase: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => TeamSizeBloc(totalTeamMembersUc: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => ScorecardFilterBloc(scorecardFilterItemsUc: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => ScorecardListBloc(scorecardListUc: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => SearchFilterBloc(teamLBSearchFilterUc: serviceLocator()),
  );

  serviceLocator.registerFactory(() => LeaderBoardBloc(
      leaderBoardUc: serviceLocator(),
      monthListUseCase: serviceLocator(),
      searchItemDataUseCase: serviceLocator(),
      filterDataUseCase: serviceLocator(),
      downloadDataUseCase: serviceLocator(),
      downloadCsvDataUseCase: serviceLocator()));

  serviceLocator.registerFactory(
    () => TeamLBListBloc(teamLBListUc: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => IndexOfAtmBloc(getAllATMListUc: serviceLocator(), ioaFilterDataUC: serviceLocator(), ioaGetSearchListUC: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => IndexOfAtmChartsBloc(
        getMachinesChartUC: serviceLocator(),
        getMTDUptimeChartUC: serviceLocator(),
        getTicketRaisedChartUC: serviceLocator(),
        getTargetMTDChartUC: serviceLocator(),
        getCeCountUC: serviceLocator(),
        ioaDownloadCsvUC: serviceLocator(),
        ioaDownloadExcelUC: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => DashBoardBloc(
        machinesDataUc: serviceLocator(),
        mtdUptimeUseCase: serviceLocator(),
        ticketRaisedDataUseCase: serviceLocator(),
        cmSynopsisUseCase: serviceLocator(),
        getDashboardTargetMTDChartUC: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => IndexOfTicketsListBloc(indexOfTicketsListUc: serviceLocator(), indexOfTicketsSearchSuggestionUc: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => TicketHistoryBloc(ticketHistoryListUc: serviceLocator(), ticketHistorySearchUc: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => TicketArchiveBloc(ticketArchiveUc: serviceLocator(), ticketArchiveDownloadDataUc: serviceLocator()),
  );

  serviceLocator.registerFactory(() => AtmDetailsStatusChartBloc(
      getTicketRaisedChartUC: serviceLocator(), getMTDUptimeChartUC: serviceLocator(), statusAndDownTimeUC: serviceLocator()));
  serviceLocator.registerFactory(
    () => TicketDetailsBloc(
        ticketRemarkHistoryUc: serviceLocator(),
        galleryUc: serviceLocator(),
        broadCategoryUc: serviceLocator(),
        subCallTypeUc: serviceLocator(),
        commentETAByCmUc: serviceLocator(),
        customerRemarkUc: serviceLocator(),
        atmLocationDetailsUc: serviceLocator(),
        ticketDetailsDownTimeUc: serviceLocator(),
        allocationUc: serviceLocator(),
        ticketDetailsUc: serviceLocator(),
        mtdUptimeUc: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => ProfileBloc(
      profileUc: serviceLocator(),
      uploadProfilePic: serviceLocator(),
      deleteProfilePicUseCase: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory(
    () => CeWiseReportBloc(
        ceWiseReportDownloadDataUc: serviceLocator(),
        ceWiseReportSearchDataUc: serviceLocator(),
        ceWiseReportExportUc: serviceLocator(),
        ceWiseReportDateUC: serviceLocator(),
        ceWiseReportFilterUC: serviceLocator(),
        ceWiseReportDataUC: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => AtmWiseReportBloc(
        atmReportSearchUc: serviceLocator(),
        atmReportListUc: serviceLocator(),
        atmReportFilterUc: serviceLocator(),
        atmReportBulkDownloadUc: serviceLocator(),
        atmReportDownloadUc: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => BulkMappingBloc(
      bmExitedCeDetailsListUc: serviceLocator(),
      bmAllCeUserListUc: serviceLocator(),
      bmGetUnMappedAtmsUc: serviceLocator(),
      bmGetAtmsDistanceUc: serviceLocator(),
      bmAssignAtmsUc: serviceLocator(),
      bmFilterDataUc: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => CePermanentMappingBloc(
        cePermanentMappingExitedListUc: serviceLocator(),
        cePermanentMappingDataUc: serviceLocator(),
        cePermanentMappingPrimaryCeUc: serviceLocator(),
        cePermanentMappingFilterUc: serviceLocator(),
        cePermanentMappingSubmitUc: serviceLocator(),
        cePermanentMappingSecondaryCeUc: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => CeTempMappingBloc(ceMappingDetailsDataUseCase: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => ModifyCeMappingBloc(
        modifyCeMappingSecondaryCeUc: serviceLocator(), modifyCeMappingPrimaryCeUc: serviceLocator(), modifyCeMappingDataUseCase: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => ManualAssignedCeBloc(
        secondaryCeDataUseCase: serviceLocator(),
        ceTempMappingFilterUc: serviceLocator(),
        ceTempDetailsUc: serviceLocator(),
        ceMappingDetailsDataUseCase: serviceLocator()),
  );

  ///UseCase
  serviceLocator.registerLazySingleton(
    () => LoginUseCase(
      loginRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => CeListLoadUseCase(
      ceMappingRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => OldImageVideoUseCase(
      atmDetailsRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<GetTicketFiltersUC>(() => GetTicketFiltersUC(atmDetailsRepo: serviceLocator.get<AtmDetailsRepository>()));

  serviceLocator.registerLazySingleton<GetTicketResponseUC>(() => GetTicketResponseUC(atmDetailsRepo: serviceLocator.get<AtmDetailsRepository>()));

  serviceLocator
      .registerLazySingleton<GetTicketSearchListUc>(() => GetTicketSearchListUc(atmDetailsRepo: serviceLocator.get<AtmDetailsRepository>()));

  serviceLocator.registerLazySingleton(
    () => DownloadCsvDataUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => TicketDetailsTabUseCase(
      ticketDetailsTabRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => TotalTeamMembersUc(
      myScorecardRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => ScorecardFilterItemsUc(
      myScorecardRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => ScorecardListUc(
      myScorecardRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => MonthListUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => LeaderBoardDataUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => SearchItemDataUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => FilterDataUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(() => DownloadDataUseCase(
        leaderBoardRepository: serviceLocator(),
      ));
  serviceLocator.registerLazySingleton(
    () => TeamLBFilterItemsUc(
      teamLBRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => TeamLBListUc(
      teamLBRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => TeamLBSearchFilterUc(
      teamLBRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => MachinesDataUseCase(dashboardBoardRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => TicketRaisedUseCase(dashboardBoardRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => MtdUptimeUseCase(dashboardBoardRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => CmSynopsisUseCase(dashboardBoardRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => GetDashboardTargetMTDChartUC(dashboardBoardRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => GetAllATMListUc(
      indexOfAtmRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => GetMachinesChartUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetMTDUptimeChartUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetTicketRaisedChartUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => GetADMTDUptimeChartUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetADTicketRaisedChartUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => StatusAndDownTimeUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetCeCountUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => IOAFilterDataUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => IOADownloadExcelUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => IOADownloadCsvUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => IOAGetSearchListUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetTargetMTDChartUC(
      indexOfAtmRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetAtmDetailsUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetADGalleryFilterDataUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );

  // getADGalleryImageDetailsRemarksDatesUC: serviceLocator(),
  // getADGalleryImageDetailsUC: serviceLocator(),
  // getADGalleryImageListUC: serviceLocator()
  serviceLocator.registerLazySingleton(
    () => GetADGalleryImageDetailsRemarksDatesUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetADGalleryImageDetailsUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GetADGalleryImageListUC(
      atmDetailsRepo: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => IndexOfTicketsListUc(indexOfTicketsRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => TicketHistoryListUc(ticketHistoryRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => TicketArchiveUc(ticketArchiveRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => TicketArchiveDownloadDataUc(ticketArchiveRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => TicketDetailsUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => MtdUptimeUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => GalleryUc(ticketDetailsRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => AllocationUc(ticketDetailsRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => TicketDetailsDownTimeUc(ticketDetailsRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => IndexOfTicketsSearchSuggestionUc(indexOfTicketsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => TicketHistorySearchUc(ticketHistoryRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => AtmLocationDetailsUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BroadCategoryUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => SubCallTypeUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CustomerRemarkUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CommentETAByCmUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => TicketRemarkHistoryUc(ticketDetailsRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => ProfileUc(profileRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => UploadProfilePicUseCase(profileRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => DeleteProfilePicUseCase(profileRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => CeWiseReportFilterUc(ceWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeWiseReportDataUc(ceWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeWiseReportDateUc(ceWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeWiseReportExportUc(ceWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeWiseReportSearchDataUc(ceWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => AtmReportBulkDownloadUc(atmWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => AtmReportFilterUc(atmWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => AtmReportListUc(atmWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => AtmReportSearchUc(atmWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => AtmReportDownloadUc(atmWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeWiseReportDownloadDataUc(ceWiseReportRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CePermanentMappingExitedListUc(cePermanentMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CePermanentMappingPrimaryCeUc(cePermanentMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CePermanentMappingSecondaryCeUc(cePermanentMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CePermanentMappingDataUc(cePermanentMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CePermanentMappingFilterUc(cePermanentMappingRepo: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => CePermanentMappingSubmitUc(cePermanentMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BMAllCeUserListUc(bulkMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BMExitedCeDetailsListUc(bulkMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BMAssignAtmsUc(bulkMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BMFilterDataUc(bulkMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BMGetAtmsDistanceUc(bulkMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => BMGetUnMappedAtmsUc(bulkMappingRepo: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => ModifyCeMappingPrimaryCeUc(tempMappingRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => ModifyCeMappingDataUseCase(tempMappingRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => ModifyCeMappingSecondaryCeUc(tempMappingRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => CeMappingManualDetailsUseCase(manualAssignedCeMappingRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => SecondaryCeDataUseCase(manualAssignedCeMappingRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeTempMappingFilterUc(manualAssignedCeMappingRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => CeTempDetailsUc(manualAssignedCeMappingRepository: serviceLocator()),
  );

  ///Repository
  serviceLocator.registerLazySingleton<LoginRepository>(
    () => LoginRepoImpl(
      loginDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CeMappingRepository>(
    () => CeMappingRepositoryImpl(
      ceMappingDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<AtmDetailsRepository>(
    () => AtmDetailsRepositoryImpl(
      atmDetailsDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketDetailsTabRepository>(
    () => TicketDetailsTabRepositoryImpl(
      ticketDetailsTabDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<MyScorecardRepo>(
    () => MyScorecardRepoImpl(
      myScorecardDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<LeaderBoardRepository>(
    () => LeaderBoardRepoImpl(
      leaderBoardDatasource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TeamLBRepo>(
    () => TeamLBRepoImpl(
      teamLBDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<IndexOfAtmRepo>(
    () => IndexOfAtmRepoImpl(
      indexOfAtmDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<DashBoardRepository>(
    () => DashBoardRepoImpl(
      dashBoardDatasource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<IndexOfTicketsRepo>(
    () => IndexOfTicketsRepoImpl(
      indexOfTicketsDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketHistoryRepo>(
    () => TicketHistoryRepoImpl(
      ticketHistoryDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketArchiveRepo>(
    () => TicketArchiveRepoImpl(
      ticketArchiveDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketDetailsRepo>(
    () => TicketDetailsRepoImpl(
      ticketDetailsDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CeWiseReportRepo>(
    () => CeWiseReportRepoImpl(
      ticketWiseDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<AtmWiseReportRepo>(
    () => AtmWiseReportRepoImpl(
      atmWiseReportDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<BulkMappingRepo>(
    () => BulkMappingRepoImpl(
      bulkMappingDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CePermanentMappingRepo>(
    () => CePermanentMappingRepoImpl(
      cePermanentMappingDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<ManualAssignedCeMappingRepository>(
    () => ManualAssignedCeMappingRepoImpl(
      manualAssignedCeDataSource: serviceLocator(),
    ),
  );

  ///DataSource
  serviceLocator.registerLazySingleton<LoginDataSource>(
    () => LoginDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CeMappingDataSource>(
    () => CeMappingDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<AtmDetailsDataSource>(
    () => AtmDetailsDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketDetailsTabDataSource>(
    () => TicketDetailsTabDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<MyScorecardDataSource>(
    () => MyScorecardDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<LeaderBoardDatasource>(
    () => LeaderBoardDatasourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TeamLBDataSource>(
    () => TeamLBDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<IndexOfAtmDataSource>(
    () => IndexOfAtmDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<DashBoardDatasource>(
    () => DashBoardDatasourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<IndexOfTicketsDataSource>(
    () => IndexOfTicketsDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketHistoryDataSource>(
    () => TicketHistoryDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketArchiveDataSource>(
    () => TicketArchiveDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<TicketDetailsDataSource>(
    () => TicketDetailsDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CeWiseReportDataSource>(
    () => CeWiseReportDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<AtmWiseReportDataSource>(
    () => AtmWiseReportDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<BulkMappingDatasource>(
    () => BulkMappingDatasourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CePermanentMappingDataSource>(
    () => CePermanentMappingDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<ManualAssignedCeDataSource>(
    () => ManualAssignedCeDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  /// external Setup
  serviceLocator.registerLazySingleton(
    () => http.Client(),
  );
  serviceLocator.registerLazySingleton(
    () => WebHttpClientManager(),
  );

  ///User Bulk Upload
  ///Bloc
  serviceLocator.registerFactory(
    () => BulkUploadBloc(
        userListUseCase: serviceLocator(),
        changePasswordUseCase: serviceLocator(),
        useCreationUseCase: serviceLocator(),
        userStatusChangeUseCase: serviceLocator(),
        updateUserDetailsUseCase: serviceLocator(),
        groupListUseCase: serviceLocator(),
        bulkUploadUseCase: serviceLocator()),
  );

  ///UseCase
  serviceLocator.registerLazySingleton(
    () => UserListUseCase(
      userListRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => CeMappingDetailsDataUseCase(
      manualAssignedCeMappingRepository: serviceLocator(),
    ),
  );

  ///Repository
  serviceLocator.registerLazySingleton<UserListRepository>(
    () => UserListRepoImpl(
      userListDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CeTempMappingRepository>(
    () => CeTempMappingRepoImpl(
      manualAssignedCeDataSource: serviceLocator(),
    ),
  );

  ///DataSource
  serviceLocator.registerLazySingleton<UsersListDataSource>(
    () => UsersListDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<CeTempMappingDataSource>(
    () => CeTempMappingDataSourceImpl(
      webHttpClientManager: serviceLocator(),
    ),
  );

  ///UseCase
  serviceLocator.registerLazySingleton(
    () => ChangePasswordUseCase(userListRepository: serviceLocator()),
  );

  ///UseCase
  serviceLocator.registerLazySingleton(
    () => UseCreationUseCase(userListRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => UserStatusChangeUseCase(userListRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => UpdateUserDetailsUseCase(userListRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => GroupListUseCase(userListRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => BulkUploadUseCase(userListRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton<LanguageDataSource>(() => LanguageDataSourceImpl(webHttpClientManager: serviceLocator()));

  serviceLocator.registerLazySingleton<LanguageRepository>(() => LanguageRepositoryImpl(serviceLocator()));

  serviceLocator.registerLazySingleton<GetLangaugeUsecase>(() => GetLangaugeUsecase(languageRepo: serviceLocator()));
  serviceLocator.registerLazySingleton<GetTranslationsUsecase>(() => GetTranslationsUsecase(languageRepo: serviceLocator()));
  serviceLocator.registerLazySingleton<LanguageBloc>(() => LanguageBloc(serviceLocator(), serviceLocator()));

  serviceLocator.registerLazySingleton<ProfileDataSource>(() => ProfileDataSourceImplementation(webHttpClientManager: serviceLocator()));

  serviceLocator.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(dataSource: serviceLocator()));

  serviceLocator.registerLazySingleton<GetPrivacyPolicyUc>(() => GetPrivacyPolicyUc(loginRepository: serviceLocator()));

  serviceLocator.registerLazySingleton<LoginUpdatePasswordUc>(() => LoginUpdatePasswordUc(profileRepository: serviceLocator()));

  serviceLocator.registerLazySingleton<UpdatePasswordUc>(() => UpdatePasswordUc(profileRepository: serviceLocator()));

  // Report/Down Tickets

  serviceLocator.registerLazySingleton<DownTicketsReportDataSource>(() => DownTicketsReportDataSourceImpl(webHttpClientManager: serviceLocator()));

  serviceLocator.registerLazySingleton<DownTicketsReportRepository>(() => DownTicketReportsRepositoryImpl(dataSource: serviceLocator()));

  serviceLocator.registerLazySingleton<GetDownTicketsReportFilter>(() => GetDownTicketsReportFilter(atmDetailsRepo: serviceLocator()));

  serviceLocator.registerLazySingleton<GetDownTicketsReports>(() => GetDownTicketsReports(atmDetailsRepo: serviceLocator()));

  serviceLocator.registerLazySingleton<ExportDownTicketsReportUc>(() => ExportDownTicketsReportUc(atmDetailsRepo: serviceLocator()));

  serviceLocator.registerLazySingleton<GetDownTicketsReportSearchDataUc>(() => GetDownTicketsReportSearchDataUc(atmDetailsRepo: serviceLocator()));

  // Index of CE
  serviceLocator.registerLazySingleton<IndexOfCeDataSource>(() => IndexOfCeDataSourceImpl(webHttpClientManager: serviceLocator()));

  serviceLocator.registerLazySingleton<IndexOfCeRepository>(() => IndexOfCeRepositoryImpl(serviceLocator()));

  serviceLocator.registerLazySingleton<GetIndexOfCEsSearchDataUc>(() => GetIndexOfCEsSearchDataUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetIndexOfCEsUc>(() => GetIndexOfCEsUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetTransactionLastUpdatedDateTimeUc>(() => GetTransactionLastUpdatedDateTimeUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetIndexOfCEFiltersUc>(() => GetIndexOfCEFiltersUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetCEATMListUc>(() => GetCEATMListUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetCEATMListSearchDataUc>(() => GetCEATMListSearchDataUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetCEATMTransactionSummaryUc>(() => GetCEATMTransactionSummaryUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetCEWiseBankListMtdUptimeUc>(() => GetCEWiseBankListMtdUptimeUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetCEMachineUpDownCountUc>(() => GetCEMachineUpDownCountUc(repository: serviceLocator()));

  serviceLocator.registerLazySingleton<GetCESummaryUc>(() => GetCESummaryUc(repository: serviceLocator()));

  // Notifications
  serviceLocator.registerLazySingleton<NotificationDataSource>(() => NotificationDataSourceImpl(webHttpClientManager: serviceLocator()));
  serviceLocator.registerLazySingleton<NotificationRepository>(() => NotificationRepositoryImpl(dataSource: serviceLocator()));

  serviceLocator.registerLazySingleton<GetNotificationUC>(() => GetNotificationUC(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetNotificationCountUc>(() => GetNotificationCountUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetNotificationFiltersUc>(() => GetNotificationFiltersUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetNotificationSearchSuggestionsUc>(() => GetNotificationSearchSuggestionsUc(repository: serviceLocator()));
  _initTempCeBloc();
}

void _initTempCeBloc() {
  /// Source
  serviceLocator.registerLazySingleton<TempMappingResource>(
    () => TempMappingResourceImpl(webHttpClientManager: serviceLocator()),
  );

  /// Repository
  serviceLocator.registerLazySingleton<TempMappingRepository>(
    () => ExpiringTempMappingRepositoryImpl(tempMappingResource: serviceLocator<TempMappingResource>()),
  );

  ///UseCase
  serviceLocator.registerLazySingleton<ActiveLeavesUsecase>(
    () => ActiveLeavesUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );
  serviceLocator.registerLazySingleton<GetFiltersUsecase>(
    () => GetFiltersUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );
  serviceLocator.registerLazySingleton<GetMappedAtmUsecase>(
    () => GetMappedAtmUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );
  serviceLocator.registerLazySingleton<UpcommingLeavesUsecase>(
    () => UpcommingLeavesUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );

  serviceLocator.registerLazySingleton<ResetMappingUsecase>(
    () => ResetMappingUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );
  serviceLocator.registerLazySingleton<GetResetMappingResonsUsecase>(
    () => GetResetMappingResonsUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );
  serviceLocator.registerLazySingleton<ExtendMappingUsecase>(
    () => ExtendMappingUsecase(
      tempMappingRepository: serviceLocator<TempMappingRepository>(),
    ),
  );

  ///Bloc
  serviceLocator.registerFactory<TempMappingBloc>(() => TempMappingBloc(
      upcommingLeavesUsecase: serviceLocator<UpcommingLeavesUsecase>(),
      activeLeavesUsecase: serviceLocator<ActiveLeavesUsecase>(),
      getFiltersUsecase: serviceLocator<GetFiltersUsecase>(),
      getMappedAtmUsecase: serviceLocator<GetMappedAtmUsecase>()));

  serviceLocator.registerFactory<ResetMappingBloc>(() => ResetMappingBloc(
        resetMappingUsecase: serviceLocator<ResetMappingUsecase>(),
        resetMappingResonsUsecase: serviceLocator<GetResetMappingResonsUsecase>(),
        extendMappingUsecase: serviceLocator<ExtendMappingUsecase>(),
      ));

  // CE Temporary Auto Mapping
  // Data Source Registration
  serviceLocator
      .registerLazySingleton<TemporaryAutoMappingDataSource>(() => TemporaryAutoMappingDataSourceImpl(webHttpClientManager: serviceLocator()));

// Repository Registration
  serviceLocator
      .registerLazySingleton<TemporaryAutoMappingRepository>(() => TemporaryAutoMappingRepositoryImpl(autoMappingDataSource: serviceLocator()));

// Use Cases Registration
  serviceLocator.registerLazySingleton<GetOnLeaveCEDetailsForTemporaryAutoMappingUc>(
      () => GetOnLeaveCEDetailsForTemporaryAutoMappingUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetFiltersForTemporaryAutoMappingUc>(() => GetFiltersForTemporaryAutoMappingUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetATMsForTemporaryAutoMappingUc>(() => GetATMsForTemporaryAutoMappingUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<GetCEsForTemporaryAutoMappingUc>(() => GetCEsForTemporaryAutoMappingUc(repository: serviceLocator()));
  serviceLocator.registerLazySingleton<SubmitCEsForTemporaryAutoMappingUc>(() => SubmitCEsForTemporaryAutoMappingUc(repository: serviceLocator()));
}

// shortcuts
// LoginBloc loginBloc = LoginBloc(loginUseCase: serviceLocator());
LoginBloc loginBloc = serviceLocator<LoginBloc>();
LanguageBloc languageBloc = serviceLocator<LanguageBloc>();
