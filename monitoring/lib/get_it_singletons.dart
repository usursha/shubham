import 'package:monitoring/api/http_client.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/data/data_sources/home_rds.dart';
import 'package:monitoring/features/home/domain/repositories/home_repo.dart';
import 'package:monitoring/features/home/domain/use_cases/all_api_list_uc.dart';
import 'package:monitoring/features/home/domain/use_cases/controller_details_uc.dart';
import 'package:monitoring/features/home/domain/use_cases/controller_list_uc.dart';
import 'package:monitoring/features/home/domain/use_cases/db_sync_usecase.dart';
import 'package:monitoring/features/home/domain/use_cases/login_details_uc.dart';
import 'package:monitoring/features/home/domain/use_cases/login_history_uc.dart';
import 'package:monitoring/features/home/presentation/manager/controller_details/controller_details_bloc.dart';
import 'package:monitoring/features/home/presentation/manager/controller_list/controller_list_bloc.dart';
import 'package:monitoring/features/home/presentation/manager/db_sync/db_sync_bloc.dart';
import 'package:monitoring/features/home/presentation/manager/login_details/login_details_cubit.dart';
import 'package:monitoring/features/home/presentation/manager/login_history/login_history_cubit.dart';
import 'package:monitoring/features/login/data/data_source/login_data_source.dart';
import 'package:monitoring/features/login/data/repo/login_repo_impl.dart';
import 'package:monitoring/features/login/domain/repo/login_repository.dart';
import 'package:monitoring/features/login/domain/use_cases/logout_usecase.dart';
import 'package:monitoring/features/login/presentation/bloc/login_bloc.dart';
import 'package:http/http.dart' as http;
import 'features/login/domain/use_cases/login_usecase.dart';

/// Create singletons (logic and services) that can be shared across the app.
final sl = GetIt.instance;

void registerSingletons() {
  // // Top level app controller
  sl.registerLazySingleton<AppLogic>(() => AppLogic());

  sl.registerFactory(
    () => DbSyncBloc(dbSyncUseCase: sl()),
  );

  sl.registerFactory(
    () => LoginBloc(loginUseCase: sl(), logoutUseCase: sl()),
  );

  sl.registerFactory(
    () => ControllerListBloc(
      allApiListUseCase: sl(),
      controllerListUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => ControllerDetailsBloc(
      controllerDetailsUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => LoginDetailsCubit(
      loginDetailsUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => LoginHistoryCubit(
      loginHistoryUseCase: sl(),
    ),
  );

  ///UseCase
  sl.registerLazySingleton(
    () => LoginUseCase(
      loginRepository: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => LogoutUseCase(
      loginRepository: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => AllApiListUseCase(
      homeRepository: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => ControllerListUseCase(
      homeRepository: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => ControllerDetailsUseCase(
      homeRepository: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => DbSyncUseCase(
      homeRepository: sl(),
    ),
  );

  sl.registerLazySingleton(
    () => LoginDetailsUseCase(
      homeRepository: sl(),
    ),
  );

  sl.registerFactory(
    () => LoginHistoryUseCase(
      homeRepository: sl(),
    ),
  );

  ///Repository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepoImpl(
      homeDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepoImpl(
      loginDataSource: sl(),
    ),
  );

  ///DataSource
  sl.registerLazySingleton<LoginDataSource>(
    () => LoginDataSourceImpl(
      httpClientManager: sl<HttpClientManager>(),
    ),
  );

  sl.registerLazySingleton<HomeDataSource>(
    () => HomeDataSourceImpl(
      httpClientManager: sl<HttpClientManager>(),
    ),
  );

  /// external Setup
  sl.registerLazySingleton(
    () => http.Client(),
  );
  sl.registerLazySingleton(
    () => HttpClientManager(),
  );
}

/// Add syntax sugar for quickly accessing the main "logic" controllers in the app
/// We deliberately do not create shortcuts for services, to discourage their use directly in the view/widget layer.
AppLogic get appLogic => sl.get<AppLogic>();
DbSyncBloc get dbSyncBloc => sl.get<DbSyncBloc>();
