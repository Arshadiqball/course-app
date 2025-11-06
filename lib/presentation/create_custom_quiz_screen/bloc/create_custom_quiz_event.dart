import 'package:equatable/equatable.dart';

abstract class CreateCustomQuizEvent extends Equatable {
  const CreateCustomQuizEvent();

  @override
  List<Object?> get props => [];
}

class CreateCustomQuizInitialEvent extends CreateCustomQuizEvent {}

class QuizNameChangedEvent extends CreateCustomQuizEvent {
  final String quizName;

  const QuizNameChangedEvent(this.quizName);

  @override
  List<Object?> get props => [quizName];
}

class CategorySelectedEvent extends CreateCustomQuizEvent {
  final String category;

  const CategorySelectedEvent(this.category);

  @override
  List<Object?> get props => [category];
}

class NumberOfQuestionsChangedEvent extends CreateCustomQuizEvent {
  final int numberOfQuestions;

  const NumberOfQuestionsChangedEvent(this.numberOfQuestions);

  @override
  List<Object?> get props => [numberOfQuestions];
}

class DifficultyLevelChangedEvent extends CreateCustomQuizEvent {
  final String difficultyLevel;

  const DifficultyLevelChangedEvent(this.difficultyLevel);

  @override
  List<Object?> get props => [difficultyLevel];
}

class StartQuizNowEvent extends CreateCustomQuizEvent {}

class SaveQuizEvent extends CreateCustomQuizEvent {}

