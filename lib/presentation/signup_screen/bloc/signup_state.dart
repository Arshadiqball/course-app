part of 'signup_bloc.dart';

class SignUpState extends Equatable {
  final String? emailOrPhone;
  final String? password;
  final String? confirmPassword;
  final bool? obscurePassword;
  final bool? obscureConfirm;

  SignUpState({
    this.emailOrPhone,
    this.password,
    this.confirmPassword,
    this.obscurePassword,
    this.obscureConfirm,
  });

  @override
  List<Object?> get props => [
        emailOrPhone,
        password,
        confirmPassword,
        obscurePassword,
        obscureConfirm,
      ];

  SignUpState copyWith({
    String? emailOrPhone,
    String? password,
    String? confirmPassword,
    bool? obscurePassword,
    bool? obscureConfirm,
  }) {
    return SignUpState(
      emailOrPhone: emailOrPhone ?? this.emailOrPhone,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirm: obscureConfirm ?? this.obscureConfirm,
    );
  }
}


