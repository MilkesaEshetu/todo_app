import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/theme_bloc.dart';

class ThemeDrawer extends StatelessWidget {
  const ThemeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return Drawer(
          backgroundColor: themeState.isDarkMode
              ? const Color(0xFF1E1E1E)
              : const Color(0xFFF5F5F5),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // Header
              DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      themeState.accentColor,
                      themeState.accentColor.withOpacity(0.7),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 30,
                      child: Icon(
                        Icons.task_alt,
                        color: themeState.accentColor,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'To-Do App',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Theme Settings',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // Theme Mode
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Card(
                  color: themeState.isDarkMode
                      ? const Color(0xFF2D2D2D)
                      : Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(
                      themeState.isDarkMode
                          ? Icons.nightlight_round
                          : Icons.wb_sunny,
                      color: themeState.accentColor,
                    ),
                    title: Text(
                      themeState.isDarkMode ? 'Dark Mode' : 'Light Mode',
                      style: TextStyle(
                        color: themeState.isDarkMode
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Switch(
                      value: themeState.isDarkMode,
                      onChanged: (value) {
                        context.read<ThemeBloc>().add(ToggleTheme());
                      },
                      activeColor: themeState.accentColor,
                    ),
                  ),
                ),
              ),

              // Accent Color Selection
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Card(
                  color: themeState.isDarkMode
                      ? const Color(0xFF2D2D2D)
                      : Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          top: 16,
                          right: 16,
                        ),
                        child: Text(
                          'Accent Color',
                          style: TextStyle(
                            color: themeState.isDarkMode
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildColorGrid(context, themeState),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // App Info
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Card(
                  color: themeState.isDarkMode
                      ? const Color(0xFF2D2D2D)
                      : Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.info, color: themeState.accentColor),
                    title: Text(
                      'About App',
                      style: TextStyle(
                        color: themeState.isDarkMode
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'To-Do App v1.0.0',
                      style: TextStyle(
                        color: themeState.isDarkMode
                            ? Colors.grey
                            : Colors.grey[600],
                      ),
                    ),
                    onTap: () {
                      _showAboutDialog(context, themeState);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Reset Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        themeState.accentColor.withOpacity(0.2),
                        themeState.accentColor.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.restore, color: themeState.accentColor),
                    title: Text(
                      'Reset to Default',
                      style: TextStyle(
                        color: themeState.isDarkMode
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {
                      context.read<ThemeBloc>().add(
                        ChangeAccentColor(const Color(0xFF6A11CB)),
                      );
                      if (themeState.isDarkMode) {
                        context.read<ThemeBloc>().add(ToggleTheme());
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildColorGrid(BuildContext context, ThemeState themeState) {
    final colors = [
      Color(0xFF6A11CB), // Purple
      Color(0xFF2575FC), // Blue
      Color(0xFF00BFA5), // Teal
      Color(0xFF00C853), // Green
      Color(0xFFF50057), // Pink
      Color(0xFFFF6D00), // Orange
      Color(0xFF6200EA), // Deep Purple
      Color(0xFF0091EA), // Light Blue
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: colors.length,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final color = colors[index];
        final isSelected = themeState.accentColor.value == color.value;

        return GestureDetector(
          onTap: () {
            context.read<ThemeBloc>().add(ChangeAccentColor(color));
          },
          child: Container(
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: isSelected
                ? const Center(
                    child: Icon(Icons.check, color: Colors.white, size: 20),
                  )
                : null,
          ),
        );
      },
    );
  }

  void _showAboutDialog(BuildContext context, ThemeState themeState) {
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
                      colors: [Color(0xFF2D2D2D), Color(0xFF1E1E1E)],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFE3F2FD), Color(0xFFF3E5F5)],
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
                  child: const Icon(
                    Icons.task_alt,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'To-Do App',
                  style: TextStyle(
                    fontSize: 24,
                    color: themeState.isDarkMode ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    fontSize: 16,
                    color: themeState.isDarkMode
                        ? Colors.grey
                        : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'A beautiful To-Do application built with Flutter and BLoC architecture.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: themeState.isDarkMode
                        ? Colors.grey[300]
                        : Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        themeState.accentColor,
                        themeState.accentColor.withOpacity(0.8),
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
                      'Close',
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
      },
    );
  }
}
