part of 'verification_code_bloc.dart';

abstract class VerificationCodeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class VerificationCodeInitialEvent extends VerificationCodeEvent {}

class CodeDigitChangedEvent extends VerificationCodeEvent {
  final int index;
  final String digit;
  CodeDigitChangedEvent(this.index, this.digit);
  @override
  List<Object?> get props => [index, digit];
}

class ResendCodeEvent extends VerificationCodeEvent {}

class TimerTickEvent extends VerificationCodeEvent {}

class DialogShownEvent extends VerificationCodeEvent {}

