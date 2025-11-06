import 'package:flutter_bloc/flutter_bloc.dart';
import 'start_quiz_event.dart';
import 'start_quiz_state.dart';

class StartQuizBloc extends Bloc<StartQuizEvent, StartQuizState> {
  StartQuizBloc(StartQuizState initialState) : super(initialState) {
    on<StartQuizInitialEvent>(_onStartQuizInitialEvent);
    on<AnswerChangedEvent>(_onAnswerChangedEvent);
    on<SubmitAnswerEvent>(_onSubmitAnswerEvent);
    on<NextQuestionEvent>(_onNextQuestionEvent);
    on<PreviousQuestionEvent>(_onPreviousQuestionEvent);
  }

  void _onStartQuizInitialEvent(
    StartQuizInitialEvent event,
    Emitter<StartQuizState> emit,
  ) {
    // Demo question
    final demoQuestion = "Which of the following is the largest gland in the human body?";
    
    emit(state.copyWith(
      quizTitle: event.quizTitle,
      quizType: event.quizType,
      totalQuestions: event.totalQuestions,
      currentQuestion: demoQuestion,
    ));
  }

  void _onAnswerChangedEvent(
    AnswerChangedEvent event,
    Emitter<StartQuizState> emit,
  ) {
    emit(state.copyWith(answer: event.answer));
  }

  void _onSubmitAnswerEvent(
    SubmitAnswerEvent event,
    Emitter<StartQuizState> emit,
  ) {
    emit(state.copyWith(isAnswerSubmitted: true));
  }

  void _onNextQuestionEvent(
    NextQuestionEvent event,
    Emitter<StartQuizState> emit,
  ) {
    if (state.currentQuestionIndex < state.totalQuestions - 1) {
      emit(state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1,
        answer: "",
        isAnswerSubmitted: false,
      ));
    }
  }

  void _onPreviousQuestionEvent(
    PreviousQuestionEvent event,
    Emitter<StartQuizState> emit,
  ) {
    if (state.currentQuestionIndex > 0) {
      emit(state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex - 1,
        answer: "",
        isAnswerSubmitted: false,
      ));
    }
  }
}

