import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/local_datasource.dart';
import '../datasources/local_datasource_impl.dart';

class TaskRepositoryImpl implements TaskRepository {
  final LocalDataSource localDataSource;

  TaskRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Task>> getAllTasks() async {
    return await localDataSource.getAllTasks();
  }

  @override
  Future<Task?> getTaskById(String id) async {
    return await localDataSource.getTaskById(id);
  }

  @override
  Future<void> addTask(Task task) async {
    await localDataSource.insertTask(task);
  }

  @override
  Future<void> updateTask(Task task) async {
    await localDataSource.updateTask(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    await localDataSource.deleteTask(id);
  }

  @override
  Stream<List<Task>> watchTasks() {
    if (localDataSource is LocalDataSourceImpl) {
      return (localDataSource as LocalDataSourceImpl).tasksStream;
    }
    return const Stream.empty();
  }
}