import 'package:flutter_bloc/flutter_bloc.dart';
import 'create_custom_quiz_event.dart';
import 'create_custom_quiz_state.dart';

class CreateCustomQuizBloc extends Bloc<CreateCustomQuizEvent, CreateCustomQuizState> {
  CreateCustomQuizBloc(CreateCustomQuizState initialState) : super(initialState) {
    on<CreateCustomQuizInitialEvent>(_onCreateCustomQuizInitialEvent);
    on<QuizNameChangedEvent>(_onQuizNameChangedEvent);
    on<CategorySelectedEvent>(_onCategorySelectedEvent);
    on<NumberOfQuestionsChangedEvent>(_onNumberOfQuestionsChangedEvent);
    on<DifficultyLevelChangedEvent>(_onDifficultyLevelChangedEvent);
    on<StartQuizNowEvent>(_onStartQuizNowEvent);
    on<SaveQuizEvent>(_onSaveQuizEvent);
  }

  void _onCreateCustomQuizInitialEvent(
    CreateCustomQuizInitialEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    final categories = [
      'Anatomy',
      'Medicine',
      'Pharmacology',
      'Physiology',
      'Pathology',
      'Surgery',
    ];

    emit(state.copyWith(categories: categories));
  }

  void _onQuizNameChangedEvent(
    QuizNameChangedEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    emit(state.copyWith(quizName: event.quizName));
  }

  void _onCategorySelectedEvent(
    CategorySelectedEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
  }

  void _onNumberOfQuestionsChangedEvent(
    NumberOfQuestionsChangedEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    emit(state.copyWith(numberOfQuestions: event.numberOfQuestions));
  }

  void _onDifficultyLevelChangedEvent(
    DifficultyLevelChangedEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    emit(state.copyWith(difficultyLevel: event.difficultyLevel));
  }

  void _onStartQuizNowEvent(
    StartQuizNowEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    // Handle start quiz logic
    emit(state);
  }

  void _onSaveQuizEvent(
    SaveQuizEvent event,
    Emitter<CreateCustomQuizState> emit,
  ) {
    // Handle save quiz logic
    emit(state);
  }
}

