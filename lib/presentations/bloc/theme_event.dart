part of 'theme_bloc.dart';

abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object> get props => [];
}

class ToggleTheme extends ThemeEvent {}

class ChangeAccentColor extends ThemeEvent {
  final Color color;

  const ChangeAccentColor(this.color);

  @override
  List<Object> get props => [color];
}

class LoadTheme extends ThemeEvent {}
