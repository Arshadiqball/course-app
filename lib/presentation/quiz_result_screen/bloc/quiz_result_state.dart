import 'package:equatable/equatable.dart';

class QuizResultState extends Equatable {
  final String userName;
  final int score;
  final int totalQuestions;
  final int pointsEarned;
  final bool isLoading;

  const QuizResultState({
    this.userName = "Mohsin",
    this.score = 46,
    this.totalQuestions = 50,
    this.pointsEarned = 200,
    this.isLoading = false,
  });

  QuizResultState copyWith({
    String? userName,
    int? score,
    int? totalQuestions,
    int? pointsEarned,
    bool? isLoading,
  }) {
    return QuizResultState(
      userName: userName ?? this.userName,
      score: score ?? this.score,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      pointsEarned: pointsEarned ?? this.pointsEarned,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [userName, score, totalQuestions, pointsEarned, isLoading];
}

