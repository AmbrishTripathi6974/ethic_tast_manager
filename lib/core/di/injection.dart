import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/database/isar_database.dart';
import 'package:task_manager/core/network/dio_client.dart';
import 'package:task_manager/core/preferences/preferences_local_data_source.dart';
import 'package:task_manager/core/router/app_router.dart';
import 'package:task_manager/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:task_manager/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:task_manager/features/auth/domain/repositories/auth_repository.dart';
import 'package:task_manager/features/auth/domain/usecases/register_user.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_in.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_out.dart';
import 'package:task_manager/features/auth/domain/usecases/watch_auth_state.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:task_manager/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:task_manager/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_manager/features/tasks/data/sync/sync_service.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';
import 'package:task_manager/features/tasks/domain/usecases/create_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/delete_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_local_tasks.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/sync_tasks.dart';
import 'package:task_manager/features/tasks/domain/usecases/toggle_task_completion.dart';
import 'package:task_manager/features/tasks/domain/usecases/undo_complete_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/update_task.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  final preferences = await SharedPreferences.getInstance();
  final isar = await IsarDatabase.open();

  sl.registerSingleton<SharedPreferences>(preferences);
  sl.registerSingleton<Isar>(isar);
  sl.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  sl.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  sl.registerSingleton<DioClient>(DioClient());
  sl.registerLazySingleton<Dio>(() => sl<DioClient>().client);
  sl.registerSingleton<ConnectivityService>(ConnectivityService());
  sl.registerSingleton<PreferencesLocalDataSource>(
    PreferencesLocalDataSource(preferences),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remote: sl(), preferences: sl()),
  );
  sl.registerLazySingleton(() => SignIn(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => WatchAuthState(sl()));
  sl.registerLazySingleton(
    () => AuthBloc(
      signIn: sl(),
      registerUser: sl(),
      signOut: sl(),
      watchAuthState: sl(),
    )..add(const AuthEvent.started()),
  );

  sl.registerLazySingleton(() => TaskLocalDataSource(sl()));
  sl.registerLazySingleton(() => TaskRemoteDataSource(sl()));
  sl.registerLazySingleton(
    () => SyncService(
      local: sl(),
      remote: sl(),
      connectivity: sl(),
      preferences: sl(),
    ),
  );
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      local: sl(),
      remote: sl(),
      connectivity: sl(),
      syncService: sl(),
    ),
  );
  sl.registerLazySingleton(() => GetLocalTasks(sl()));
  sl.registerLazySingleton(() => GetTask(sl()));
  sl.registerLazySingleton(() => CreateTask(sl()));
  sl.registerLazySingleton(() => UpdateTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => ToggleTaskCompletion(sl()));
  sl.registerLazySingleton(() => UndoCompleteTask(sl()));
  sl.registerLazySingleton(() => SyncTasks(sl()));
  sl.registerFactory(
    () => TaskBloc(
      getLocalTasks: sl(),
      getTask: sl(),
      createTask: sl(),
      updateTask: sl(),
      deleteTask: sl(),
      toggleTaskCompletion: sl(),
      undoCompleteTask: sl(),
      syncTasks: sl(),
      connectivity: sl(),
      syncService: sl(),
    ),
  );

  sl.registerLazySingleton(() => ThemeCubit(sl())..load());
  sl.registerLazySingleton(() => createRouter(sl()));
}
