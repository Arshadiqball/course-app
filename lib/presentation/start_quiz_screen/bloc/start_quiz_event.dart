import 'package:equatable/equatable.dart';

abstract class StartQuizEvent extends Equatable {
  const StartQuizEvent();

  @override
  List<Object?> get props => [];
}

class StartQuizInitialEvent extends StartQuizEvent {
  final String quizTitle;
  final String quizType;
  final int totalQuestions;

  const StartQuizInitialEvent({
    required this.quizTitle,
    required this.quizType,
    required this.totalQuestions,
  });

  @override
  List<Object?> get props => [quizTitle, quizType, totalQuestions];
}

class AnswerChangedEvent extends StartQuizEvent {
  final String answer;

  const AnswerChangedEvent(this.answer);

  @override
  List<Object?> get props => [answer];
}

class SubmitAnswerEvent extends StartQuizEvent {}

class NextQuestionEvent extends StartQuizEvent {}

class PreviousQuestionEvent extends StartQuizEvent {}

