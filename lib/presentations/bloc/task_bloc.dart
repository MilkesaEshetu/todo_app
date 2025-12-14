// // ignore: depend_on_referenced_packages
// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import '../../domain/entities/task.dart';
// import '../../domain/repositories/task_repository.dart';
// import '../../core/utils/app_date_utils.dart';

// part 'task_event.dart';
// part 'task_state.dart';

// class TaskBloc extends Bloc<TaskEvent, TaskState> {
//   final TaskRepository taskRepository;
//   String _selectedDay;

//   TaskBloc({required this.taskRepository})
//     : _selectedDay = DateUtils.getCurrentDay(),
//       super(TaskInitial()) {
//     on<LoadTasks>(_onLoadTasks);
//     on<AddTask>(_onAddTask);
//     on<UpdateTask>(_onUpdateTask);
//     on<DeleteTask>(_onDeleteTask);
//     on<ToggleTaskCompletion>(_onToggleTaskCompletion);

//     // Load tasks for current day on initialization
//     add(LoadTasks(_selectedDay));
//   }

//   Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
//     emit(TaskLoading());
//     try {
//       _selectedDay = event.day;
//       final tasks = await taskRepository.getTasksByDay(event.day);
//       emit(TaskLoaded(tasks: tasks, selectedDay: event.day));
//     } catch (e) {
//       emit(TaskError('Failed to load tasks: $e'));
//     }
//   }

//   Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
//     try {
//       final newTask = Task(
//         id: DateTime.now().millisecondsSinceEpoch.toString(),
//         title: event.title,
//         description: event.description,
//         isCompleted: false,
//         day: event.day,
//         createdAt: DateTime.now(),
//       );

//       await taskRepository.addTask(newTask);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         if (currentState.selectedDay == event.day) {
//           final updatedTasks = [...currentState.tasks, newTask];
//           emit(
//             TaskLoaded(
//               tasks: updatedTasks,
//               selectedDay: currentState.selectedDay,
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       emit(TaskError('Failed to add task: $e'));
//     }
//   }

//   Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
//     try {
//       await taskRepository.updateTask(event.task);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         final updatedTasks = currentState.tasks.map((task) {
//           return task.id == event.task.id ? event.task : task;
//         }).toList();

//         emit(
//           TaskLoaded(
//             tasks: updatedTasks,
//             selectedDay: currentState.selectedDay,
//           ),
//         );
//       }
//     } catch (e) {
//       emit(TaskError('Failed to update task: $e'));
//     }
//   }

//   Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
//     try {
//       await taskRepository.deleteTask(event.taskId);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         final updatedTasks = currentState.tasks
//             .where((task) => task.id != event.taskId)
//             .toList();

//         emit(
//           TaskLoaded(
//             tasks: updatedTasks,
//             selectedDay: currentState.selectedDay,
//           ),
//         );
//       }
//     } catch (e) {
//       emit(TaskError('Failed to delete task: $e'));
//     }
//   }

//   Future<void> _onToggleTaskCompletion(
//     ToggleTaskCompletion event,
//     Emitter<TaskState> emit,
//   ) async {
//     try {
//       final updatedTask = event.task.copyWith(
//         isCompleted: !event.task.isCompleted,
//       );

//       await taskRepository.updateTask(updatedTask);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         final updatedTasks = currentState.tasks.map((task) {
//           return task.id == event.task.id ? updatedTask : task;
//         }).toList();

//         emit(
//           TaskLoaded(
//             tasks: updatedTasks,
//             selectedDay: currentState.selectedDay,
//           ),
//         );
//       }
//     } catch (e) {
//       emit(TaskError('Failed to toggle task: $e'));
//     }
//   }
// }

// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import '../../domain/entities/task.dart';
// import '../../domain/repositories/task_repository.dart';
// // Remove this import: import '../../core/utils/app_date_utils.dart';

// part 'task_event.dart';
// part 'task_state.dart';

// class TaskBloc extends Bloc<TaskEvent, TaskState> {
//   final TaskRepository taskRepository;
//   String _selectedDay;

//   TaskBloc({required this.taskRepository})
//     : _selectedDay = _getCurrentDay(), // Use local method
//       super(TaskInitial()) {
//     on<LoadTasks>(_onLoadTasks);
//     on<AddTask>(_onAddTask);
//     on<UpdateTask>(_onUpdateTask);
//     on<DeleteTask>(_onDeleteTask);
//     on<ToggleTaskCompletion>(_onToggleTaskCompletion);

//     // Load tasks for current day on initialization
//     add(LoadTasks(_selectedDay));
//   }

//   // Helper method to get current day
//   static String _getCurrentDay() {
//     final now = DateTime.now();
//     final days = [
//       'Sunday',
//       'Monday',
//       'Tuesday',
//       'Wednesday',
//       'Thursday',
//       'Friday',
//       'Saturday',
//     ];
//     return days[now.weekday % 7];
//   }

//   Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
//     try {
//       emit(TaskLoading());
//       _selectedDay = event.day;
//       final tasks = await taskRepository.getTasksByDay(event.day);
//       emit(TaskLoaded(tasks: tasks, selectedDay: event.day));
//     } catch (e) {
//       emit(TaskError('Failed to load tasks: $e'));
//     }
//   }

//   // ... rest of the methods remain the same ...
//   Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
//     try {
//       final newTask = Task(
//         id: DateTime.now().millisecondsSinceEpoch.toString(),
//         title: event.title,
//         description: event.description,
//         isCompleted: false,
//         day: event.day,
//         createdAt: DateTime.now(),
//       );

//       await taskRepository.addTask(newTask);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         if (currentState.selectedDay == event.day) {
//           final updatedTasks = [...currentState.tasks, newTask];
//           emit(
//             TaskLoaded(
//               tasks: updatedTasks,
//               selectedDay: currentState.selectedDay,
//             ),
//           );
//         } else {
//           // If adding to a different day, reload current day
//           final tasks = await taskRepository.getTasksByDay(
//             currentState.selectedDay,
//           );
//           emit(TaskLoaded(tasks: tasks, selectedDay: currentState.selectedDay));
//         }
//       } else {
//         // If not in TaskLoaded state, reload tasks for current day
//         final tasks = await taskRepository.getTasksByDay(_selectedDay);
//         emit(TaskLoaded(tasks: tasks, selectedDay: _selectedDay));
//       }
//     } catch (e) {
//       if (state is TaskLoaded) {
//         emit(state);
//       } else {
//         emit(TaskError('Failed to add task: $e'));
//       }
//     }
//   }

//   Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
//     try {
//       await taskRepository.updateTask(event.task);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         final updatedTasks = currentState.tasks.map((task) {
//           return task.id == event.task.id ? event.task : task;
//         }).toList();

//         emit(
//           TaskLoaded(
//             tasks: updatedTasks,
//             selectedDay: currentState.selectedDay,
//           ),
//         );
//       }
//     } catch (e) {
//       if (state is TaskLoaded) {
//         emit(state);
//       } else {
//         emit(TaskError('Failed to update task: $e'));
//       }
//     }
//   }

//   Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
//     try {
//       await taskRepository.deleteTask(event.taskId);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         final updatedTasks = currentState.tasks
//             .where((task) => task.id != event.taskId)
//             .toList();

//         emit(
//           TaskLoaded(
//             tasks: updatedTasks,
//             selectedDay: currentState.selectedDay,
//           ),
//         );
//       }
//     } catch (e) {
//       if (state is TaskLoaded) {
//         emit(state);
//       } else {
//         emit(TaskError('Failed to delete task: $e'));
//       }
//     }
//   }

//   Future<void> _onToggleTaskCompletion(
//     ToggleTaskCompletion event,
//     Emitter<TaskState> emit,
//   ) async {
//     try {
//       final updatedTask = event.task.copyWith(
//         isCompleted: !event.task.isCompleted,
//       );

//       await taskRepository.updateTask(updatedTask);

//       if (state is TaskLoaded) {
//         final currentState = state as TaskLoaded;
//         final updatedTasks = currentState.tasks.map((task) {
//           return task.id == event.task.id ? updatedTask : task;
//         }).toList();

//         emit(
//           TaskLoaded(
//             tasks: updatedTasks,
//             selectedDay: currentState.selectedDay,
//           ),
//         );
//       }
//     } catch (e) {
//       if (state is TaskLoaded) {
//         emit(state);
//       } else {
//         emit(TaskError('Failed to toggle task: $e'));
//       }
//     }
//   }
// }

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository taskRepository;
  String _selectedDay;

  TaskBloc({required this.taskRepository})
    : _selectedDay = _getCurrentDay(),
      super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);

    // Load tasks for current day on initialization
    add(LoadTasks(_selectedDay));
  }

  // Local helper method
  static String _getCurrentDay() {
    final now = DateTime.now();
    final days = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
    ];
    return days[now.weekday % 7];
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    try {
      emit(TaskLoading());
      _selectedDay = event.day;
      final tasks = await taskRepository.getTasksByDay(event.day);
      emit(TaskLoaded(tasks: tasks, selectedDay: event.day));
    } catch (e) {
      emit(TaskError('Failed to load tasks: $e'));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
    try {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        description: event.description,
        isCompleted: false,
        day: event.day,
        createdAt: DateTime.now(),
      );

      await taskRepository.addTask(newTask);

      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        if (currentState.selectedDay == event.day) {
          final updatedTasks = [...currentState.tasks, newTask];
          emit(
            TaskLoaded(
              tasks: updatedTasks,
              selectedDay: currentState.selectedDay,
            ),
          );
        } else {
          final tasks = await taskRepository.getTasksByDay(
            currentState.selectedDay,
          );
          emit(TaskLoaded(tasks: tasks, selectedDay: currentState.selectedDay));
        }
      } else {
        final tasks = await taskRepository.getTasksByDay(_selectedDay);
        emit(TaskLoaded(tasks: tasks, selectedDay: _selectedDay));
      }
    } catch (e) {
      if (state is TaskLoaded) {
        emit(state);
      } else {
        emit(TaskError('Failed to add task: $e'));
      }
    }
  }

  Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
    try {
      await taskRepository.updateTask(event.task);

      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        final updatedTasks = currentState.tasks.map((task) {
          return task.id == event.task.id ? event.task : task;
        }).toList();

        emit(
          TaskLoaded(
            tasks: updatedTasks,
            selectedDay: currentState.selectedDay,
          ),
        );
      }
    } catch (e) {
      if (state is TaskLoaded) {
        emit(state);
      } else {
        emit(TaskError('Failed to update task: $e'));
      }
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    try {
      await taskRepository.deleteTask(event.taskId);

      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        final updatedTasks = currentState.tasks
            .where((task) => task.id != event.taskId)
            .toList();

        emit(
          TaskLoaded(
            tasks: updatedTasks,
            selectedDay: currentState.selectedDay,
          ),
        );
      }
    } catch (e) {
      if (state is TaskLoaded) {
        emit(state);
      } else {
        emit(TaskError('Failed to delete task: $e'));
      }
    }
  }

  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletion event,
    Emitter<TaskState> emit,
  ) async {
    try {
      final updatedTask = event.task.copyWith(
        isCompleted: !event.task.isCompleted,
      );

      await taskRepository.updateTask(updatedTask);

      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        final updatedTasks = currentState.tasks.map((task) {
          return task.id == event.task.id ? updatedTask : task;
        }).toList();

        emit(
          TaskLoaded(
            tasks: updatedTasks,
            selectedDay: currentState.selectedDay,
          ),
        );
      }
    } catch (e) {
      if (state is TaskLoaded) {
        emit(state);
      } else {
        emit(TaskError('Failed to toggle task: $e'));
      }
    }
  }
}
