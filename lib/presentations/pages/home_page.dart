import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/domain/entities/task.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../bloc/task_bloc.dart';
import '../bloc/theme_bloc.dart';
import '../widgets/day_selector.dart';
import '../widgets/task_card.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/theme_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TaskBloc(taskRepository: TaskRepositoryImpl()),
        ),
      ],
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  // Local helper method
  String getCurrentDay() {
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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'To-Do App',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            backgroundColor: themeState.accentColor,
            elevation: 4,
            actions: [
              IconButton(
                icon: Icon(
                  themeState.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  color: Colors.white,
                ),
                onPressed: () {
                  context.read<ThemeBloc>().add(ToggleTheme());
                },
              ),
            ],
          ),
          drawer: const ThemeDrawer(),
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: themeState.isDarkMode
                    ? [
                        const Color(0xFF1E1E1E),
                        const Color(0xFF121212),
                        const Color(0xFF0A0A0A),
                      ]
                    : [
                        const Color(0xFFE3F2FD),
                        const Color(0xFFF3E5F5),
                        const Color(0xFFE8F5E9),
                      ],
              ),
            ),
            child: BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                final selectedDay = state is TaskLoaded
                    ? state.selectedDay
                    : getCurrentDay();

                return Column(
                  children: [
                    // Day Selector with gradient
                    Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: themeState.isDarkMode
                              ? [
                                  const Color(0xFF2D2D2D),
                                  const Color(0xFF1E1E1E),
                                ]
                              : [
                                  const Color(0xFFFCE4EC),
                                  const Color(0xFFE1F5FE),
                                ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: themeState.isDarkMode
                                ? Colors.black.withOpacity(0.4)
                                : Colors.blueGrey.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: DaySelector(
                          selectedDay: selectedDay,
                          onDaySelected: (day) {
                            context.read<TaskBloc>().add(LoadTasks(day));
                          },
                        ),
                      ),
                    ),

                    // Task List
                    Expanded(
                      child: _buildTaskList(
                        context,
                        state,
                        selectedDay,
                        themeState,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          floatingActionButton: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  themeState.accentColor,
                  themeState.accentColor.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: themeState.accentColor.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: FloatingActionButton(
              onPressed: () => _showAddTaskDialog(context),
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTaskList(
    BuildContext context,
    TaskState state,
    String selectedDay,
    ThemeState themeState,
  ) {
    if (state is TaskLoading) {
      return Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: themeState.isDarkMode
                  ? [const Color(0xFF2D2D2D), const Color(0xFF1E1E1E)]
                  : [const Color(0xFFE3F2FD), const Color(0xFFF3E5F5)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  themeState.accentColor,
                ),
                strokeWidth: 3,
              ),
              const SizedBox(height: 16),
              Text(
                'Loading Tasks...',
                style: TextStyle(
                  color: themeState.isDarkMode
                      ? Colors.white
                      : const Color(0xFF37474F),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (state is TaskError) {
      return Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            gradient: themeState.isDarkMode
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF2D0000), Color(0xFF1A0000)],
                  )
                : const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFEBEE), Color(0xFFFFF3E0)],
                  ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: themeState.isDarkMode
                    ? Colors.red.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error,
                color: themeState.isDarkMode
                    ? const Color(0xFFEF5350)
                    : const Color(0xFFD32F2F),
                size: 64,
              ),
              const SizedBox(height: 16),
              Text(
                state.message,
                style: TextStyle(
                  color: themeState.isDarkMode
                      ? const Color(0xFFEF5350)
                      : const Color(0xFFD32F2F),
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      themeState.isDarkMode
                          ? const Color(0xFFEF5350)
                          : const Color(0xFFD32F2F),
                      themeState.isDarkMode
                          ? const Color(0xFFE53935)
                          : const Color(0xFFF44336),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    context.read<TaskBloc>().add(LoadTasks(getCurrentDay()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Retry',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (state is TaskLoaded) {
      final tasks = state.tasks;

      if (tasks.isEmpty) {
        return Center(
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              gradient: themeState.isDarkMode
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1B2E1B), Color(0xFF0F1A0F)],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFE8F5E9), Color(0xFFF1F8E9)],
                    ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: themeState.isDarkMode
                      ? Colors.green.withOpacity(0.1)
                      : Colors.green.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        themeState.accentColor,
                        themeState.accentColor.withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Icon(Icons.task, size: 64, color: Colors.white),
                ),
                const SizedBox(height: 20),
                Text(
                  'No tasks for $selectedDay',
                  style: TextStyle(
                    fontSize: 20,
                    color: themeState.isDarkMode
                        ? Colors.white
                        : const Color(0xFF2E7D32),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tap + to add your first task',
                  style: TextStyle(
                    fontSize: 16,
                    color: themeState.isDarkMode
                        ? Colors.grey
                        : const Color(0xFF546E7A),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return RefreshIndicator(
        backgroundColor: themeState.accentColor,
        color: Colors.white,
        onRefresh: () async {
          context.read<TaskBloc>().add(LoadTasks(selectedDay));
        },
        child: ListView.builder(
          itemCount: tasks.length,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemBuilder: (context, index) {
            final task = tasks[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: TaskCard(
                task: task,
                onToggle: () {
                  context.read<TaskBloc>().add(ToggleTaskCompletion(task));
                },
                onDelete: () {
                  _showDeleteConfirmation(context, task);
                },
              ),
            );
          },
        ),
      );
    }

    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(themeState.accentColor),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final themeState = context.read<ThemeBloc>().state;
    final bloc = context.read<TaskBloc>();
    final currentState = bloc.state;
    final selectedDay = currentState is TaskLoaded
        ? currentState.selectedDay
        : getCurrentDay();

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: themeState.isDarkMode
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2D2D2D), Color(0xFF1E1E1E)],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFE3F2FD),
                        Color(0xFFF3E5F5),
                        Color(0xFFE8F5E9),
                      ],
                    ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: themeState.isDarkMode
                      ? Colors.black.withOpacity(0.5)
                      : Colors.blueGrey.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: AddTaskDialog(
              selectedDay: selectedDay,
              onSubmit: (title, description) {
                bloc.add(
                  AddTask(
                    title: title,
                    description: description,
                    day: selectedDay,
                  ),
                );
                Navigator.of(context).pop();
              },
            ),
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, Task task) {
    final themeState = context.read<ThemeBloc>().state;

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: themeState.isDarkMode
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2D0000), Color(0xFF1A0000)],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFFFEBEE), Color(0xFFFFF3E0)],
                    ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: themeState.isDarkMode
                      ? Colors.red.withOpacity(0.2)
                      : Colors.red.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        themeState.isDarkMode
                            ? const Color(0xFFEF5350)
                            : const Color(0xFFF44336),
                        themeState.isDarkMode
                            ? const Color(0xFFD32F2F)
                            : const Color(0xFFD32F2F),
                      ],
                    ),
                  ),
                  child: const Icon(
                    Icons.delete_forever,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Delete "${task.title}"?',
                  style: TextStyle(
                    fontSize: 20,
                    color: themeState.isDarkMode
                        ? Colors.white
                        : const Color(0xFFD32F2F),
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'This action cannot be undone',
                  style: TextStyle(
                    color: themeState.isDarkMode
                        ? Colors.grey
                        : const Color(0xFF757575),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: themeState.isDarkMode
                              ? const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF424242),
                                    Color(0xFF303030),
                                  ],
                                )
                              : const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF9E9E9E),
                                    Color(0xFF757575),
                                  ],
                                ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              themeState.isDarkMode
                                  ? const Color(0xFFEF5350)
                                  : const Color(0xFFF44336),
                              themeState.isDarkMode
                                  ? const Color(0xFFD32F2F)
                                  : const Color(0xFFD32F2F),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<TaskBloc>().add(DeleteTask(task.id));
                            Navigator.of(context).pop();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            'Delete',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
