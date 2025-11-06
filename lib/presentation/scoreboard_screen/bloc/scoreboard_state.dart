import 'package:equatable/equatable.dart';

class ScoreboardState extends Equatable {
  final int totalQuizzesAttempted;
  final int bestScore;
  final int averageAccuracy;
  final String totalTimeSpent;
  final List<int> quizzesAttemptedData;
  final List<int> bestScoreData;
  final List<int> averageAccuracyData;
  final List<int> timeSpentData;

  const ScoreboardState({
    this.totalQuizzesAttempted = 15,
    this.bestScore = 98,
    this.averageAccuracy = 85,
    this.totalTimeSpent = "3h 42m",
    this.quizzesAttemptedData = const [],
    this.bestScoreData = const [],
    this.averageAccuracyData = const [],
    this.timeSpentData = const [],
  });

  ScoreboardState copyWith({
    int? totalQuizzesAttempted,
    int? bestScore,
    int? averageAccuracy,
    String? totalTimeSpent,
    List<int>? quizzesAttemptedData,
    List<int>? bestScoreData,
    List<int>? averageAccuracyData,
    List<int>? timeSpentData,
  }) {
    return ScoreboardState(
      totalQuizzesAttempted: totalQuizzesAttempted ?? this.totalQuizzesAttempted,
      bestScore: bestScore ?? this.bestScore,
      averageAccuracy: averageAccuracy ?? this.averageAccuracy,
      totalTimeSpent: totalTimeSpent ?? this.totalTimeSpent,
      quizzesAttemptedData: quizzesAttemptedData ?? this.quizzesAttemptedData,
      bestScoreData: bestScoreData ?? this.bestScoreData,
      averageAccuracyData: averageAccuracyData ?? this.averageAccuracyData,
      timeSpentData: timeSpentData ?? this.timeSpentData,
    );
  }

  @override
  List<Object?> get props => [
        totalQuizzesAttempted,
        bestScore,
        averageAccuracy,
        totalTimeSpent,
        quizzesAttemptedData,
        bestScoreData,
        averageAccuracyData,
        timeSpentData,
      ];
}

