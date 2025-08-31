import 'package:get_it/get_it.dart';

import 'core/storage/storage_helper.dart';
import 'data/datasources/local_datasource.dart';
import 'data/datasources/local_datasource_impl.dart';
import 'data/repositories/task_repository_impl.dart';
import 'domain/repositories/task_repository.dart';
import 'domain/usecases/add_task.dart';
import 'domain/usecases/delete_task.dart';
import 'domain/usecases/get_tasks.dart';
import 'domain/usecases/update_task.dart';
import 'domain/usecases/watch_tasks.dart';
import 'presentation/bloc/tasks_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core - Storage helper (no async initialization needed!)
  sl.registerLazySingleton(() => StorageHelper());

  // Data sources
  sl.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(storageHelper: sl()),
  );

  // Repository
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(localDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => AddTask(sl()));
  sl.registerLazySingleton(() => UpdateTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => WatchTasks(sl()));

  // BLoC
  sl.registerFactory(() => TasksBloc(
        getTasks: sl(),
        addTask: sl(),
        updateTask: sl(),
        deleteTask: sl(),
        watchTasks: sl(),
      ));
}