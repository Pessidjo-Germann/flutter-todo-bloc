import 'package:equatable/equatable.dart';
import '../../domain/entities/task.dart';

abstract class TasksState extends Equatable {
  const TasksState();

  @override
  List<Object?> get props => [];
}

class TasksInitial extends TasksState {
  const TasksInitial();
}

class TasksLoading extends TasksState {
  const TasksLoading();
}

class TasksLoaded extends TasksState {
  final List<Task> tasks;

  const TasksLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];

  List<Task> get completedTasks => tasks.where((task) => task.isCompleted).toList();
  List<Task> get incompleteTasks => tasks.where((task) => !task.isCompleted).toList();
}

class TasksError extends TasksState {
  final String message;

  const TasksError(this.message);

  @override
  List<Object?> get props => [message];
}

class TaskOperationInProgress extends TasksState {
  final List<Task> tasks;

  const TaskOperationInProgress(this.tasks);

  @override
  List<Object?> get props => [tasks];
}