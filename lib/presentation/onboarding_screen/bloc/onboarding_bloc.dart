import '../models/onboarding_model.dart';
import '../../../core/app_export.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc(OnboardingState initialState) : super(initialState) {
    on<OnboardingInitialEvent>(_onInitialize);
    on<LoginButtonPressedEvent>(_onLoginButtonPressed);
  }

  _onInitialize(
    OnboardingInitialEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(state.copyWith(
      onboardingModel: OnboardingModel(),
    ));
  }

  _onLoginButtonPressed(
    LoginButtonPressedEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(state.copyWith(
      shouldNavigateToLogin: true,
    ));
  }
}
