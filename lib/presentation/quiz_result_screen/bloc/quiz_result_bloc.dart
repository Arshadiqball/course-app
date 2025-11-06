import 'package:flutter_bloc/flutter_bloc.dart';
import 'quiz_result_event.dart';
import 'quiz_result_state.dart';

class QuizResultBloc extends Bloc<QuizResultEvent, QuizResultState> {
  QuizResultBloc(QuizResultState initialState) : super(initialState) {
    on<QuizResultInitialEvent>(_onQuizResultInitialEvent);
  }

  void _onQuizResultInitialEvent(
    QuizResultInitialEvent event,
    Emitter<QuizResultState> emit,
  ) {
    // Calculate points based on score (example: 4 points per correct answer)
    final pointsEarned = event.score * 4;
    
    emit(state.copyWith(
      score: event.score,
      totalQuestions: event.totalQuestions,
      pointsEarned: pointsEarned,
    ));
  }
}

