import 'package:flutter_bloc/flutter_bloc.dart';
import 'change_password_event.dart';
import 'change_password_state.dart';

class ChangePasswordBloc extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc(ChangePasswordState initialState) : super(initialState) {
    on<ChangePasswordInitialEvent>(_onChangePasswordInitialEvent);
    on<PasswordChangedEvent>(_onPasswordChangedEvent);
    on<ConfirmPasswordChangedEvent>(_onConfirmPasswordChangedEvent);
    on<TogglePasswordVisibilityEvent>(_onTogglePasswordVisibilityEvent);
    on<ToggleConfirmPasswordVisibilityEvent>(_onToggleConfirmPasswordVisibilityEvent);
    on<ConfirmButtonPressedEvent>(_onConfirmButtonPressedEvent);
  }

  void _onChangePasswordInitialEvent(
    ChangePasswordInitialEvent event,
    Emitter<ChangePasswordState> emit,
  ) {
    emit(state);
  }

  void _onPasswordChangedEvent(
    PasswordChangedEvent event,
    Emitter<ChangePasswordState> emit,
  ) {
    emit(state.copyWith(password: event.password));
  }

  void _onConfirmPasswordChangedEvent(
    ConfirmPasswordChangedEvent event,
    Emitter<ChangePasswordState> emit,
  ) {
    emit(state.copyWith(confirmPassword: event.confirmPassword));
  }

  void _onTogglePasswordVisibilityEvent(
    TogglePasswordVisibilityEvent event,
    Emitter<ChangePasswordState> emit,
  ) {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void _onToggleConfirmPasswordVisibilityEvent(
    ToggleConfirmPasswordVisibilityEvent event,
    Emitter<ChangePasswordState> emit,
  ) {
    emit(state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));
  }

  void _onConfirmButtonPressedEvent(
    ConfirmButtonPressedEvent event,
    Emitter<ChangePasswordState> emit,
  ) {
    // Handle password change logic here
    // Could validate passwords match, etc.
    emit(state);
  }
}

