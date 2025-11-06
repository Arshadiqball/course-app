part of 'reset_password_bloc.dart';

class ResetPasswordState extends Equatable {
  final String? mobileNumber;

  ResetPasswordState({this.mobileNumber});

  @override
  List<Object?> get props => [mobileNumber];

  ResetPasswordState copyWith({String? mobileNumber}) {
    return ResetPasswordState(
      mobileNumber: mobileNumber ?? this.mobileNumber,
    );
  }
}

