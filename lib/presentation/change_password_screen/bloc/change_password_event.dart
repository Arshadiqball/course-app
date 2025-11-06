import 'package:equatable/equatable.dart';

abstract class ChangePasswordEvent extends Equatable {
  const ChangePasswordEvent();

  @override
  List<Object?> get props => [];
}

class ChangePasswordInitialEvent extends ChangePasswordEvent {}

class PasswordChangedEvent extends ChangePasswordEvent {
  final String password;

  const PasswordChangedEvent(this.password);

  @override
  List<Object?> get props => [password];
}

class ConfirmPasswordChangedEvent extends ChangePasswordEvent {
  final String confirmPassword;

  const ConfirmPasswordChangedEvent(this.confirmPassword);

  @override
  List<Object?> get props => [confirmPassword];
}

class TogglePasswordVisibilityEvent extends ChangePasswordEvent {}

class ToggleConfirmPasswordVisibilityEvent extends ChangePasswordEvent {}

class ConfirmButtonPressedEvent extends ChangePasswordEvent {}

