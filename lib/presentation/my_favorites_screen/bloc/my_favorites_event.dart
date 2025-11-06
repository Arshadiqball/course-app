import 'package:equatable/equatable.dart';

abstract class MyFavoritesEvent extends Equatable {
  const MyFavoritesEvent();

  @override
  List<Object?> get props => [];
}

class MyFavoritesInitialEvent extends MyFavoritesEvent {}

