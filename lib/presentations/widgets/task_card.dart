import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task.dart';
import '../bloc/theme_bloc.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final Function() onToggle;
  final Function() onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final themeState = context.watch<ThemeBloc>().state;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: task.isCompleted
              ? [
                  themeState.isDarkMode
                      ? const Color(0xFF1B2E1B)
                      : const Color(0xFFE8F5E9),
                  themeState.isDarkMode
                      ? const Color(0xFF0F1A0F)
                      : const Color(0xFFC8E6C9),
                ]
              : [
                  themeState.isDarkMode
                      ? const Color(0xFF1E2B40)
                      : const Color(0xFFE3F2FD),
                  themeState.isDarkMode
                      ? const Color(0xFF0F1520)
                      : const Color(0xFFBBDEFB),
                ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: task.isCompleted
                ? (themeState.isDarkMode
                      ? Colors.green.withOpacity(0.2)
                      : Colors.green.withOpacity(0.2))
                : (themeState.isDarkMode
                      ? Colors.blue.withOpacity(0.2)
                      : Colors.blue.withOpacity(0.2)),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onToggle,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Checkbox with gradient
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: task.isCompleted
                          ? [
                              themeState.isDarkMode
                                  ? const Color(0xFF4CAF50)
                                  : const Color(0xFF4CAF50),
                              themeState.isDarkMode
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFF2E7D32),
                            ]
                          : [
                              themeState.accentColor,
                              themeState.accentColor.withOpacity(0.8),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: task.isCompleted
                          ? (themeState.isDarkMode
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFF4CAF50))
                          : themeState.accentColor,
                      width: 2,
                    ),
                  ),
                  child: Checkbox(
                    value: task.isCompleted,
                    onChanged: (_) => onToggle(),
                    fillColor: MaterialStateProperty.all(Colors.transparent),
                    checkColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    side: BorderSide.none,
                  ),
                ),
                const SizedBox(width: 16),

                // Task details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: task.isCompleted
                              ? (themeState.isDarkMode
                                    ? const Color(0xFF81C784)
                                    : const Color(0xFF2E7D32))
                              : (themeState.isDarkMode
                                    ? Colors.white
                                    : themeState.accentColor),
                          decoration: task.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (task.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          task.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: task.isCompleted
                                ? (themeState.isDarkMode
                                      ? const Color(0xFFA5D6A7)
                                      : const Color(0xFF4CAF50))
                                : (themeState.isDarkMode
                                      ? Colors.grey[300]
                                      : const Color(0xFF546E7A)),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // Status and delete button
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: task.isCompleted
                              ? [
                                  themeState.isDarkMode
                                      ? const Color(0xFF4CAF50)
                                      : const Color(0xFF4CAF50),
                                  themeState.isDarkMode
                                      ? const Color(0xFF2E7D32)
                                      : const Color(0xFF2E7D32),
                                ]
                              : [
                                  themeState.isDarkMode
                                      ? const Color(0xFFFF9800)
                                      : const Color(0xFFFF9800),
                                  themeState.isDarkMode
                                      ? const Color(0xFFF57C00)
                                      : const Color(0xFFF57C00),
                                ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        task.isCompleted ? 'Completed' : 'Pending',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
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
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:
                                (themeState.isDarkMode
                                        ? const Color(0xFFEF5350)
                                        : const Color(0xFFF44336))
                                    .withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.delete, size: 18),
                        color: Colors.white,
                        onPressed: onDelete,
                        padding: const EdgeInsets.all(6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
