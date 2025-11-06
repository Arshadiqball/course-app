import 'package:equatable/equatable.dart';

class StartQuizState extends Equatable {
  final String quizTitle;
  final String quizType; // "Mock Quizzes" or "Custom Quizzes"
  final int currentQuestionIndex;
  final int totalQuestions;
  final String currentQuestion;
  final String answer;
  final bool isAnswerSubmitted;

  const StartQuizState({
    this.quizTitle = "",
    this.quizType = "Mock Quizzes",
    this.currentQuestionIndex = 0,
    this.totalQuestions = 50,
    this.currentQuestion = "",
    this.answer = "",
    this.isAnswerSubmitted = false,
  });

  StartQuizState copyWith({
    String? quizTitle,
    String? quizType,
    int? currentQuestionIndex,
    int? totalQuestions,
    String? currentQuestion,
    String? answer,
    bool? isAnswerSubmitted,
  }) {
    return StartQuizState(
      quizTitle: quizTitle ?? this.quizTitle,
      quizType: quizType ?? this.quizType,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      currentQuestion: currentQuestion ?? this.currentQuestion,
      answer: answer ?? this.answer,
      isAnswerSubmitted: isAnswerSubmitted ?? this.isAnswerSubmitted,
    );
  }

  double get progress => currentQuestionIndex / totalQuestions;

  @override
  List<Object?> get props => [
        quizTitle,
        quizType,
        currentQuestionIndex,
        totalQuestions,
        currentQuestion,
        answer,
        isAnswerSubmitted,
      ];
}

