part of 'task_bloc.dart';

//import 'package:todo_app/domain/entities/task.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object> get props => [];
}

class LoadTasks extends TaskEvent {
  final String day;

  const LoadTasks(this.day);

  @override
  List<Object> get props => [day];
}

class AddTask extends TaskEvent {
  final String title;
  final String description;
  final String day;

  const AddTask({
    required this.title,
    required this.description,
    required this.day,
  });

  @override
  List<Object> get props => [title, description, day];
}

class UpdateTask extends TaskEvent {
  final Task task;

  const UpdateTask(this.task);

  @override
  List<Object> get props => [task];
}

class DeleteTask extends TaskEvent {
  final String taskId;

  const DeleteTask(this.taskId);

  @override
  List<Object> get props => [taskId];
}

class ToggleTaskCompletion extends TaskEvent {
  final Task task;

  const ToggleTaskCompletion(this.task);

  @override
  List<Object> get props => [task];
}
