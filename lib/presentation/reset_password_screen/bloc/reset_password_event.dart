part of 'reset_password_bloc.dart';

abstract class ResetPasswordEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ResetPasswordInitialEvent extends ResetPasswordEvent {}

class MobileNumberChangedEvent extends ResetPasswordEvent {
  final String value;
  MobileNumberChangedEvent(this.value);
  @override
  List<Object?> get props => [value];
}

