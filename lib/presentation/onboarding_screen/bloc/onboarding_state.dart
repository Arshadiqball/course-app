part of 'onboarding_bloc.dart';

class OnboardingState extends Equatable {
  final OnboardingModel? onboardingModel;
  final bool? shouldNavigateToLogin;

  OnboardingState({
    this.onboardingModel,
    this.shouldNavigateToLogin,
  });

  @override
  List<Object?> get props => [
        onboardingModel,
        shouldNavigateToLogin,
      ];

  OnboardingState copyWith({
    OnboardingModel? onboardingModel,
    bool? shouldNavigateToLogin,
  }) {
    return OnboardingState(
      onboardingModel: onboardingModel ?? this.onboardingModel,
      shouldNavigateToLogin:
          shouldNavigateToLogin ?? this.shouldNavigateToLogin,
    );
  }
}
