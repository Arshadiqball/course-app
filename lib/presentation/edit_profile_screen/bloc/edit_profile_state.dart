import 'package:equatable/equatable.dart';

class EditProfileState extends Equatable {
  final String name;
  final String email;
  final String password;
  final bool obscurePassword;

  const EditProfileState({
    this.name = "Mohsin Ahmed",
    this.email = "Gilbertjones001@gmail.com",
    this.password = "***********",
    this.obscurePassword = true,
  });

  EditProfileState copyWith({
    String? name,
    String? email,
    String? password,
    bool? obscurePassword,
  }) {
    return EditProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
    );
  }

  @override
  List<Object?> get props => [name, email, password, obscurePassword];
}

