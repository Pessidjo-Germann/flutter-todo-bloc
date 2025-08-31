import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/update_task.dart';
import '../../domain/usecases/watch_tasks.dart';
import 'tasks_event.dart';
import 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;
  final WatchTasks watchTasks;

  StreamSubscription<List<Task>>? _tasksSubscription;

  TasksBloc({
    required this.getTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
    required this.watchTasks,
  }) : super(const TasksInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<WatchTasksStarted>(_onWatchTasksStarted);
    on<TasksUpdated>(_onTasksUpdated);
    on<AddTaskEvent>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);
    on<ToggleTaskCompleted>(_onToggleTaskCompleted);
  }

  Future<void> _onLoadTasks(
    LoadTasks event,
    Emitter<TasksState> emit,
  ) async {
    emit(const TasksLoading());
    try {
      final tasks = await getTasks();
      emit(TasksLoaded(tasks));
      // Start watching for changes after initial load
      add(const WatchTasksStarted());
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> _onWatchTasksStarted(
    WatchTasksStarted event,
    Emitter<TasksState> emit,
  ) async {
    await _tasksSubscription?.cancel();
    _tasksSubscription = watchTasks().listen(
      (tasks) => add(TasksUpdated(tasks)),
    );
  }

  void _onTasksUpdated(
    TasksUpdated event,
    Emitter<TasksState> emit,
  ) {
    emit(TasksLoaded(event.tasks));
  }

  Future<void> _onAddTask(
    AddTaskEvent event,
    Emitter<TasksState> emit,
  ) async {
    if (state is TasksLoaded) {
      final currentTasks = (state as TasksLoaded).tasks;
      emit(TaskOperationInProgress(currentTasks));
      try {
        await addTask(event.task);
      } catch (e) {
        emit(TasksError(e.toString()));
      }
    }
  }

  Future<void> _onUpdateTask(
    UpdateTaskEvent event,
    Emitter<TasksState> emit,
  ) async {
    if (state is TasksLoaded) {
      final currentTasks = (state as TasksLoaded).tasks;
      emit(TaskOperationInProgress(currentTasks));
      try {
        await updateTask(event.task);
      } catch (e) {
        emit(TasksError(e.toString()));
      }
    }
  }

  Future<void> _onDeleteTask(
    DeleteTaskEvent event,
    Emitter<TasksState> emit,
  ) async {
    if (state is TasksLoaded) {
      final currentTasks = (state as TasksLoaded).tasks;
      emit(TaskOperationInProgress(currentTasks));
      try {
        await deleteTask(event.taskId);
      } catch (e) {
        emit(TasksError(e.toString()));
      }
    }
  }

  Future<void> _onToggleTaskCompleted(
    ToggleTaskCompleted event,
    Emitter<TasksState> emit,
  ) async {
    if (state is TasksLoaded) {
      final currentTasks = (state as TasksLoaded).tasks;
      emit(TaskOperationInProgress(currentTasks));
      try {
        final updatedTask = event.task.copyWith(
          isCompleted: !event.task.isCompleted,
          updatedAt: DateTime.now(),
        );
        await updateTask(updatedTask);
      } catch (e) {
        emit(TasksError(e.toString()));
      }
    }
  }

  @override
  Future<void> close() {
    _tasksSubscription?.cancel();
    return super.close();
  }
}