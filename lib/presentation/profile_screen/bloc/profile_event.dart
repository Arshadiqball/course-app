import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class ProfileInitialEvent extends ProfileEvent {}

class ToggleDarkModeEvent extends ProfileEvent {
  final bool value;

  const ToggleDarkModeEvent(this.value);

  @override
  List<Object?> get props => [value];
}

