import 'package:equatable/equatable.dart';

abstract class ProfileMainScreenEvent extends Equatable {
  const ProfileMainScreenEvent();

  @override
  List<Object?> get props => [];
}

class ProfileInitialEvent extends ProfileMainScreenEvent {}

class ToggleDarkModeEvent extends ProfileMainScreenEvent {
  final bool value;

  const ToggleDarkModeEvent(this.value);

  @override
  List<Object?> get props => [value];
}

