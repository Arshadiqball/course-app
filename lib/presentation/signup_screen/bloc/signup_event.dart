part of 'signup_bloc.dart';

abstract class SignUpEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignUpInitialEvent extends SignUpEvent {}

class TogglePasswordVisibilityEvent extends SignUpEvent {}

class ToggleConfirmVisibilityEvent extends SignUpEvent {}

class EmailChangedEvent extends SignUpEvent {
  final String value;
  EmailChangedEvent(this.value);
  @override
  List<Object?> get props => [value];
}

class PasswordChangedEvent extends SignUpEvent {
  final String value;
  PasswordChangedEvent(this.value);
  @override
  List<Object?> get props => [value];
}

class ConfirmChangedEvent extends SignUpEvent {
  final String value;
  ConfirmChangedEvent(this.value);
  @override
  List<Object?> get props => [value];
}


