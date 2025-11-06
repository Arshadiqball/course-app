import 'package:equatable/equatable.dart';

abstract class QuizResultEvent extends Equatable {
  const QuizResultEvent();

  @override
  List<Object?> get props => [];
}

class QuizResultInitialEvent extends QuizResultEvent {
  final int score;
  final int totalQuestions;

  const QuizResultInitialEvent({
    required this.score,
    required this.totalQuestions,
  });

  @override
  List<Object?> get props => [score, totalQuestions];
}

