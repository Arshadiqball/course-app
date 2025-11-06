import 'package:equatable/equatable.dart';

abstract class QuizBankEvent extends Equatable {
  const QuizBankEvent();

  @override
  List<Object?> get props => [];
}

class QuizBankInitialEvent extends QuizBankEvent {}

class StartQuizEvent extends QuizBankEvent {
  final String quizId;

  const StartQuizEvent(this.quizId);

  @override
  List<Object?> get props => [quizId];
}

class AttemptAgainEvent extends QuizBankEvent {
  final String quizId;

  const AttemptAgainEvent(this.quizId);

  @override
  List<Object?> get props => [quizId];
}

