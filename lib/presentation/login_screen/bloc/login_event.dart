part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginInitialEvent extends LoginEvent {}

class ToggleRememberMeEvent extends LoginEvent {}

class TogglePasswordVisibilityEvent extends LoginEvent {}

class EmailChangedEvent extends LoginEvent {
  final String value;
  EmailChangedEvent(this.value);
  @override
  List<Object?> get props => [value];
}

class PasswordChangedEvent extends LoginEvent {
  final String value;
  PasswordChangedEvent(this.value);
  @override
  List<Object?> get props => [value];
}


