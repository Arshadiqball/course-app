import 'package:equatable/equatable.dart';

class ChangePasswordState extends Equatable {
  final String password;
  final String confirmPassword;
  final bool obscurePassword;
  final bool obscureConfirmPassword;

  const ChangePasswordState({
    this.password = "",
    this.confirmPassword = "",
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
  });

  ChangePasswordState copyWith({
    String? password,
    String? confirmPassword,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
  }) {
    return ChangePasswordState(
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword: obscureConfirmPassword ?? this.obscureConfirmPassword,
    );
  }

  @override
  List<Object?> get props => [password, confirmPassword, obscurePassword, obscureConfirmPassword];
}

