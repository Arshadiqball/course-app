part of 'splash_bloc.dart';

class SplashState extends Equatable {
  final SplashModel? splashModel;
  final double? logoScale;
  final bool? shouldNavigate;

  SplashState({
    this.splashModel,
    this.logoScale,
    this.shouldNavigate,
  });

  @override
  List<Object?> get props => [
        splashModel,
        logoScale,
        shouldNavigate,
      ];

  SplashState copyWith({
    SplashModel? splashModel,
    double? logoScale,
    bool? shouldNavigate,
  }) {
    return SplashState(
      splashModel: splashModel ?? this.splashModel,
      logoScale: logoScale ?? this.logoScale,
      shouldNavigate: shouldNavigate ?? this.shouldNavigate,
    );
  }
}
