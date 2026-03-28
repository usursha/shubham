import 'package:ceworkflow/app/feature/absent_request/data/data_source/absent_request_data_source.dart';
import 'package:ceworkflow/app/feature/absent_request/data/repository/absent_request_repository_impl.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/repository/absent_request_repository.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_absent_slot_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_leave_type_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_reason_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_submit_leave_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/presentation/bloc/absent_request_bloc.dart';
import 'package:ceworkflow/app/feature/auth_screen/data/data_source/auth_screen_data_source.dart';
import 'package:ceworkflow/app/feature/auth_screen/data/repository/auth_screen_repository_impl.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/repository/auth_screen_repository.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/use_cases/app_config_load_usecase.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/bloc/auth_screen_bloc.dart';
import 'package:ceworkflow/app/feature/guidelines/data/data_source/guidelines_data_source.dart';
import 'package:ceworkflow/app/feature/guidelines/data/repository/guidelines_repository_impl.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/repository/guidelines_repository.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/use_cases/guidelines_load_usecase.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_bloc.dart';
import 'package:ceworkflow/app/feature/language_screen/data/data_source/language_data_source.dart';
import 'package:ceworkflow/app/feature/language_screen/data/repository/language_repository_impl.dart';
import 'package:ceworkflow/app/feature/language_screen/domain/repository/language_repository.dart';
import 'package:ceworkflow/app/feature/language_screen/domain/use_cases/language_usecase.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/bloc/language_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/data_source/leaderboard_data_source.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/repository/leaderboard_repository_impl.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/apply_filter_data_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/load_filter_data_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/month_year_load_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/login/data/data_source/login_data_source.dart';
import 'package:ceworkflow/app/feature/login/data/repository/login_repository_impl.dart';
import 'package:ceworkflow/app/feature/login/domain/repository/login_repository.dart';
import 'package:ceworkflow/app/feature/login/domain/use_cases/user_details_usercase.dart';
import 'package:ceworkflow/app/feature/login/domain/use_cases/user_login_usecase.dart';
import 'package:ceworkflow/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ceworkflow/app/feature/scorecard/data/data_source/scorecard_data_source.dart';
import 'package:ceworkflow/app/feature/scorecard/data/repository/scorecard_repository_impl.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/repository/scorecard_repository.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/use_cases/scorecard_load_usecase.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_bloc.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

final serviceLocator = GetIt.instance;

void setUpLocator() {
  ///Bloc
  serviceLocator.registerFactory(
    () => AuthScreenBloc(appConfigUseCase: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => LoginBloc(loginUseCase: serviceLocator(), userDetailsUseCase: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => LanguageBloc(languageUseCase: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => LeaderBoardBloc(monthYearUseCase: serviceLocator(), loadFilterDataUseCase: serviceLocator(), applyFilterDataUseCase: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => GuidelinesBloc(guidelinesUseCase: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => ScoreCardBloc(scoreCardUseCase: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => AbsentRequestBloc(
        absentRequestReasonUseCase: serviceLocator(),
        absentRequestAbsentSlotUseCase: serviceLocator(),
        absentRequestSubmitLeaveUseCase: serviceLocator(),
        absentRequestLeaveTypeUseCase: serviceLocator()),
  );

  ///UseCase
  serviceLocator.registerLazySingleton(
    () => AppConfigUseCase(
      authScreenRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => LoginUseCase(
      loginRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => LanguageUseCase(
      languageRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => UserDetailsUseCase(
      loginRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => MonthYearUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => LoadFilterDataUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => GuidelinesUseCase(
      guidelinesRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => ScoreCardUseCase(
      scoreCardRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => ApplyFilterDataUseCase(
      leaderBoardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => AbsentRequestReasonUseCase(
      absentRequestRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => AbsentRequestLeaveTypeUseCase(
      absentRequestRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => AbsentRequestAbsentSlotUseCase(
      absentRequestRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => AbsentRequestSubmitLeaveUseCase(
      absentRequestRepository: serviceLocator(),
    ),
  );

  ///Repository
  serviceLocator.registerLazySingleton<AuthScreenRepository>(
    () => AuthScreenRepositoryImpl(
      authScreenDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(
      loginDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<LanguageRepository>(
    () => LanguageRepositoryImpl(
      languageDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<LeaderBoardRepository>(
    () => LeaderBoardRepositoryImpl(
      leaderBoardDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<GuidelinesRepository>(
    () => GuidelinesRepositoryImpl(
      guidelinesDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<ScoreCardRepository>(
    () => ScoreCardRepositoryImpl(
      scoreCardDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<AbsentRequestRepository>(
    () => AbsentRequestRepositoryImpl(
      absentRequestDataSource: serviceLocator(),
    ),
  );

  ///DataSource
  serviceLocator.registerLazySingleton<AuthScreenDataSource>(
    () => AuthScreenDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<LoginDataSource>(
    () => LoginDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<LanguageDataSource>(
    () => LanguageDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<LeaderBoardDataSource>(
    () => LeaderBoardDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<ScoreCardDataSource>(
    () => ScoreCardDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<GuidelinesDataSource>(
    () => GuidelinesDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<AbsentRequestDataSource>(
    () => AbsentRequestDataSourceImpl(
      httpClientManager: serviceLocator(),
    ),
  );

  /// external Setup
  serviceLocator.registerLazySingleton(
    () => http.Client(),
  );
  serviceLocator.registerLazySingleton(
    () => HttpClientManager(),
  );
}
