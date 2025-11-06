import 'package:equatable/equatable.dart';

abstract class ScoreboardEvent extends Equatable {
  const ScoreboardEvent();

  @override
  List<Object?> get props => [];
}

class ScoreboardInitialEvent extends ScoreboardEvent {}

