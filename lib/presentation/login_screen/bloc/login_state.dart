part of 'login_bloc.dart';

class LoginState extends Equatable {
  final bool? rememberMe;
  final bool? obscurePassword;
  final String? emailOrPhone;
  final String? password;

  LoginState({
    this.rememberMe,
    this.obscurePassword,
    this.emailOrPhone,
    this.password,
  });

  @override
  List<Object?> get props => [rememberMe, obscurePassword, emailOrPhone, password];

  LoginState copyWith({
    bool? rememberMe,
    bool? obscurePassword,
    String? emailOrPhone,
    String? password,
  }) {
    return LoginState(
      rememberMe: rememberMe ?? this.rememberMe,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      emailOrPhone: emailOrPhone ?? this.emailOrPhone,
      password: password ?? this.password,
    );
  }
}


