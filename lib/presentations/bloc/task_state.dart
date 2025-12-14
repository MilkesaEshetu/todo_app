part of 'task_bloc.dart';

//import 'package:todo_app/domain/entities/task.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<Task> tasks;
  final String selectedDay;

  const TaskLoaded({required this.tasks, required this.selectedDay});

  @override
  List<Object> get props => [tasks, selectedDay];
}

class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);

  @override
  List<Object> get props => [message];
}
