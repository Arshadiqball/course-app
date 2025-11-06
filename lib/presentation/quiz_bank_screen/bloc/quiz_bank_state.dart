import 'package:equatable/equatable.dart';

class QuizItem {
  final String id;
  final String title;
  final String? subtitle;
  final String difficulty;
  final int questionCount;
  final String? lastAttempt;

  QuizItem({
    required this.id,
    required this.title,
    this.subtitle,
    this.difficulty = "",
    required this.questionCount,
    this.lastAttempt,
  });
}

class QuizBankState extends Equatable {
  final List<QuizItem> mockQuizzes;
  final List<QuizItem> customQuizzes;
  final int totalQuizzesAttempted;
  final List<int> scoreboardData;

  const QuizBankState({
    this.mockQuizzes = const [],
    this.customQuizzes = const [],
    this.totalQuizzesAttempted = 0,
    this.scoreboardData = const [],
  });

  QuizBankState copyWith({
    List<QuizItem>? mockQuizzes,
    List<QuizItem>? customQuizzes,
    int? totalQuizzesAttempted,
    List<int>? scoreboardData,
  }) {
    return QuizBankState(
      mockQuizzes: mockQuizzes ?? this.mockQuizzes,
      customQuizzes: customQuizzes ?? this.customQuizzes,
      totalQuizzesAttempted: totalQuizzesAttempted ?? this.totalQuizzesAttempted,
      scoreboardData: scoreboardData ?? this.scoreboardData,
    );
  }

  @override
  List<Object?> get props => [mockQuizzes, customQuizzes, totalQuizzesAttempted, scoreboardData];
}

