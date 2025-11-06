part of 'splash_bloc.dart';

abstract class SplashEvent extends Equatable {
  SplashEvent();

  @override
  List<Object?> get props => [];
}

class SplashInitialEvent extends SplashEvent {}
