part of 'verification_code_bloc.dart';

class VerificationCodeState extends Equatable {
  final List<String>? code;
  final int? resendTimer;
  final bool? canResend;
  final bool? dialogShown;

  VerificationCodeState({
    this.code,
    this.resendTimer,
    this.canResend,
    this.dialogShown,
  });

  @override
  List<Object?> get props => [code, resendTimer, canResend, dialogShown];

  VerificationCodeState copyWith({
    List<String>? code,
    int? resendTimer,
    bool? canResend,
    bool? dialogShown,
  }) {
    return VerificationCodeState(
      code: code ?? this.code,
      resendTimer: resendTimer ?? this.resendTimer,
      canResend: canResend ?? this.canResend,
      dialogShown: dialogShown ?? this.dialogShown,
    );
  }
}

