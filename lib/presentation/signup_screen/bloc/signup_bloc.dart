import '../../../core/app_export.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc(SignUpState initialState) : super(initialState) {
    on<SignUpInitialEvent>(_onInitialize);
    on<TogglePasswordVisibilityEvent>(_onTogglePasswordVisibility);
    on<ToggleConfirmVisibilityEvent>(_onToggleConfirmVisibility);
    on<EmailChangedEvent>(_onEmailChanged);
    on<PasswordChangedEvent>(_onPasswordChanged);
    on<ConfirmChangedEvent>(_onConfirmChanged);
  }

  _onInitialize(
    SignUpInitialEvent event,
    Emitter<SignUpState> emit,
  ) async {}

  _onTogglePasswordVisibility(
    TogglePasswordVisibilityEvent event,
    Emitter<SignUpState> emit,
  ) async {
    emit(state.copyWith(obscurePassword: !(state.obscurePassword ?? true)));
  }

  _onToggleConfirmVisibility(
    ToggleConfirmVisibilityEvent event,
    Emitter<SignUpState> emit,
  ) async {
    emit(state.copyWith(obscureConfirm: !(state.obscureConfirm ?? true)));
  }

  _onEmailChanged(EmailChangedEvent event, Emitter<SignUpState> emit) async {
    emit(state.copyWith(emailOrPhone: event.value));
  }

  _onPasswordChanged(PasswordChangedEvent event, Emitter<SignUpState> emit) async {
    emit(state.copyWith(password: event.value));
  }

  _onConfirmChanged(ConfirmChangedEvent event, Emitter<SignUpState> emit) async {
    emit(state.copyWith(confirmPassword: event.value));
  }
}


