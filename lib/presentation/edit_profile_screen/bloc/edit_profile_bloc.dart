import 'package:flutter_bloc/flutter_bloc.dart';
import 'edit_profile_event.dart';
import 'edit_profile_state.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  EditProfileBloc(EditProfileState initialState) : super(initialState) {
    on<EditProfileInitialEvent>(_onEditProfileInitialEvent);
    on<NameChangedEvent>(_onNameChangedEvent);
    on<EmailChangedEvent>(_onEmailChangedEvent);
    on<PasswordChangedEvent>(_onPasswordChangedEvent);
    on<TogglePasswordVisibilityEvent>(_onTogglePasswordVisibilityEvent);
    on<ConfirmButtonPressedEvent>(_onConfirmButtonPressedEvent);
  }

  void _onEditProfileInitialEvent(
    EditProfileInitialEvent event,
    Emitter<EditProfileState> emit,
  ) {
    emit(state);
  }

  void _onNameChangedEvent(
    NameChangedEvent event,
    Emitter<EditProfileState> emit,
  ) {
    emit(state.copyWith(name: event.name));
  }

  void _onEmailChangedEvent(
    EmailChangedEvent event,
    Emitter<EditProfileState> emit,
  ) {
    emit(state.copyWith(email: event.email));
  }

  void _onPasswordChangedEvent(
    PasswordChangedEvent event,
    Emitter<EditProfileState> emit,
  ) {
    emit(state.copyWith(password: event.password));
  }

  void _onTogglePasswordVisibilityEvent(
    TogglePasswordVisibilityEvent event,
    Emitter<EditProfileState> emit,
  ) {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void _onConfirmButtonPressedEvent(
    ConfirmButtonPressedEvent event,
    Emitter<EditProfileState> emit,
  ) {
    // Handle confirm button press - could navigate back or show success message
    emit(state);
  }
}

