import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _isDarkModeKey = 'isDarkMode';
  static const String _accentColorKey = 'accentColor';

  ThemeBloc() : super(ThemeState.initial()) {
    on<ToggleTheme>(_onToggleTheme);
    on<ChangeAccentColor>(_onChangeAccentColor);
    on<LoadTheme>(_onLoadTheme);

    add(LoadTheme());
  }

  Future<void> _onLoadTheme(LoadTheme event, Emitter<ThemeState> emit) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isDarkMode = prefs.getBool(_isDarkModeKey) ?? false;
      final accentColorValue = prefs.getInt(_accentColorKey) ?? 0xFF6A11CB;
      final accentColor = Color(accentColorValue);

      emit(state.copyWith(isDarkMode: isDarkMode, accentColor: accentColor));
    } catch (e) {
      emit(state);
    }
  }

  Future<void> _onToggleTheme(
    ToggleTheme event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      final newState = state.copyWith(isDarkMode: !state.isDarkMode);
      emit(newState);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_isDarkModeKey, newState.isDarkMode);
    } catch (e) {
      emit(state);
    }
  }

  Future<void> _onChangeAccentColor(
    ChangeAccentColor event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      final newState = state.copyWith(accentColor: event.color);
      emit(newState);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_accentColorKey, event.color.value);
    } catch (e) {
      emit(state);
    }
  }
}
