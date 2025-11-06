part of 'onboarding_bloc.dart';

abstract class OnboardingEvent extends Equatable {
  OnboardingEvent();

  @override
  List<Object?> get props => [];
}

class OnboardingInitialEvent extends OnboardingEvent {}

class LoginButtonPressedEvent extends OnboardingEvent {}
