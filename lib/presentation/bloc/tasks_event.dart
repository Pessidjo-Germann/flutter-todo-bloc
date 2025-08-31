import 'package:equatable/equatable.dart';
import '../../domain/entities/task.dart';

abstract class TasksEvent extends Equatable {
  const TasksEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasks extends TasksEvent {
  const LoadTasks();
}

class WatchTasksStarted extends TasksEvent {
  const WatchTasksStarted();
}

class TasksUpdated extends TasksEvent {
  final List<Task> tasks;

  const TasksUpdated(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class AddTaskEvent extends TasksEvent {
  final Task task;

  const AddTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

class UpdateTaskEvent extends TasksEvent {
  final Task task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

class DeleteTaskEvent extends TasksEvent {
  final String taskId;

  const DeleteTaskEvent(this.taskId);

  @override
  List<Object?> get props => [taskId];
}

class ToggleTaskCompleted extends TasksEvent {
  final Task task;

  const ToggleTaskCompleted(this.task);

  @override
  List<Object?> get props => [task];
}