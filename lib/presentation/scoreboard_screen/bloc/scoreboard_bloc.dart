import 'package:flutter_bloc/flutter_bloc.dart';
import 'scoreboard_event.dart';
import 'scoreboard_state.dart';

class ScoreboardBloc extends Bloc<ScoreboardEvent, ScoreboardState> {
  ScoreboardBloc(ScoreboardState initialState) : super(initialState) {
    on<ScoreboardInitialEvent>(_onScoreboardInitialEvent);
  }

  void _onScoreboardInitialEvent(
    ScoreboardInitialEvent event,
    Emitter<ScoreboardState> emit,
  ) {
    // Demo data
    final quizzesAttemptedData = [5, 10, 20, 40, 50, 30, 25, 15];
    final bestScoreData = [45, 50, 40, 48, 50, 45, 50];
    final averageAccuracyData = [40, 45, 42, 45, 43, 44, 45];
    final timeSpentData = [10, 20, 15, 30, 25, 20, 15, 10];

    emit(state.copyWith(
      quizzesAttemptedData: quizzesAttemptedData,
      bestScoreData: bestScoreData,
      averageAccuracyData: averageAccuracyData,
      timeSpentData: timeSpentData,
    ));
  }
}

