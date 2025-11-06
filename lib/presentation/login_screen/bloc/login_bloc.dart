import '../../../core/app_export.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(LoginState initialState) : super(initialState) {
    on<LoginInitialEvent>(_onInitialize);
    on<ToggleRememberMeEvent>(_onToggleRemember);
    on<TogglePasswordVisibilityEvent>(_onToggleVisibility);
    on<EmailChangedEvent>(_onEmailChanged);
    on<PasswordChangedEvent>(_onPasswordChanged);
  }

  _onInitialize(
    LoginInitialEvent event,
    Emitter<LoginState> emit,
  ) async {}

  _onToggleRemember(
    ToggleRememberMeEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(rememberMe: !(state.rememberMe ?? false)));
  }

  _onToggleVisibility(
    TogglePasswordVisibilityEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(obscurePassword: !(state.obscurePassword ?? true)));
  }

  _onEmailChanged(
    EmailChangedEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(emailOrPhone: event.value));
  }

  _onPasswordChanged(
    PasswordChangedEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(password: event.value));
  }
}


