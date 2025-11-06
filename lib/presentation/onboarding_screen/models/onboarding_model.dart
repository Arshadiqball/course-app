import 'package:equatable/equatable.dart';
import '../../../core/app_export.dart';

/// This class is used in the [onboarding_screen] screen.

// ignore_for_file: must_be_immutable
class OnboardingModel extends Equatable {
  OnboardingModel({
    this.mainTitle,
    this.description,
    this.loginButtonText,
    this.signInText,
    this.id,
  }) {
    mainTitle = mainTitle ?? "Your Personalized\nLearning Hub";
    description = description ??
        "It is a long established fact that a reader will be distracted by the readable content.";
    loginButtonText = loginButtonText ?? "Login";
    signInText = signInText ?? "Already have an account ? Log In";
    id = id ?? "";
  }

  String? mainTitle;
  String? description;
  String? loginButtonText;
  String? signInText;
  String? id;

  OnboardingModel copyWith({
    String? mainTitle,
    String? description,
    String? loginButtonText,
    String? signInText,
    String? id,
  }) {
    return OnboardingModel(
      mainTitle: mainTitle ?? this.mainTitle,
      description: description ?? this.description,
      loginButtonText: loginButtonText ?? this.loginButtonText,
      signInText: signInText ?? this.signInText,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
        mainTitle,
        description,
        loginButtonText,
        signInText,
        id,
      ];
}
