part of 'theme_bloc.dart';

class ThemeState extends Equatable {
  final bool isDarkMode;
  final Color accentColor;

  const ThemeState({required this.isDarkMode, required this.accentColor});

  factory ThemeState.initial() {
    return const ThemeState(
      isDarkMode: false,
      accentColor: Color(0xFF6A11CB), // Purple
    );
  }

  ThemeState copyWith({bool? isDarkMode, Color? accentColor}) {
    return ThemeState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      accentColor: accentColor ?? this.accentColor,
    );
  }

  @override
  List<Object> get props => [isDarkMode, accentColor];
}
