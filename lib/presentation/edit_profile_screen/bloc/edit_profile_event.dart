import 'package:equatable/equatable.dart';

abstract class EditProfileEvent extends Equatable {
  const EditProfileEvent();

  @override
  List<Object?> get props => [];
}

class EditProfileInitialEvent extends EditProfileEvent {}

class NameChangedEvent extends EditProfileEvent {
  final String name;

  const NameChangedEvent(this.name);

  @override
  List<Object?> get props => [name];
}

class EmailChangedEvent extends EditProfileEvent {
  final String email;

  const EmailChangedEvent(this.email);

  @override
  List<Object?> get props => [email];
}

class PasswordChangedEvent extends EditProfileEvent {
  final String password;

  const PasswordChangedEvent(this.password);

  @override
  List<Object?> get props => [password];
}

class TogglePasswordVisibilityEvent extends EditProfileEvent {}

class ConfirmButtonPressedEvent extends EditProfileEvent {}

