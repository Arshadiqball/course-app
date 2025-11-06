import 'package:flutter_bloc/flutter_bloc.dart';
import 'quiz_bank_event.dart';
import 'quiz_bank_state.dart';

class QuizBankBloc extends Bloc<QuizBankEvent, QuizBankState> {
  QuizBankBloc(QuizBankState initialState) : super(initialState) {
    on<QuizBankInitialEvent>(_onQuizBankInitialEvent);
    on<StartQuizEvent>(_onStartQuizEvent);
    on<AttemptAgainEvent>(_onAttemptAgainEvent);
  }

  void _onQuizBankInitialEvent(
    QuizBankInitialEvent event,
    Emitter<QuizBankState> emit,
  ) {
    // Demo data
    final mockQuizzes = [
      QuizItem(
        id: '1',
        title: 'Anatomy',
        subtitle: 'Human Body',
        difficulty: 'EASY',
        questionCount: 50,
      ),
      QuizItem(
        id: '2',
        title: 'Medicine',
        subtitle: 'Pharmacology',
        questionCount: 50,
      ),
    ];

    final customQuizzes = [
      QuizItem(
        id: '3',
        title: 'My Custom Quiz',
        questionCount: 30,
        lastAttempt: 'May 01, 2025',
      ),
      QuizItem(
        id: '4',
        title: 'Suggested Quiz',
        questionCount: 20,
        lastAttempt: 'Jan 15, 2025',
      ),
    ];

    final scoreboardData = [5, 10, 20, 40, 50, 30, 25, 15];

    emit(state.copyWith(
      mockQuizzes: mockQuizzes,
      customQuizzes: customQuizzes,
      totalQuizzesAttempted: 15,
      scoreboardData: scoreboardData,
    ));
  }

  void _onStartQuizEvent(
    StartQuizEvent event,
    Emitter<QuizBankState> emit,
  ) {
    // Handle quiz start logic
    emit(state);
  }

  void _onAttemptAgainEvent(
    AttemptAgainEvent event,
    Emitter<QuizBankState> emit,
  ) {
    // Handle attempt again logic
    emit(state);
  }
}

