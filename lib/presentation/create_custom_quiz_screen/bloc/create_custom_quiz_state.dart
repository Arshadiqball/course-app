import 'package:equatable/equatable.dart';

class CreateCustomQuizState extends Equatable {
  final String quizName;
  final String? selectedCategory;
  final int numberOfQuestions;
  final String difficultyLevel;
  final List<String> categories;

  const CreateCustomQuizState({
    this.quizName = "",
    this.selectedCategory,
    this.numberOfQuestions = 25,
    this.difficultyLevel = "Medium",
    this.categories = const [],
  });

  CreateCustomQuizState copyWith({
    String? quizName,
    String? selectedCategory,
    int? numberOfQuestions,
    String? difficultyLevel,
    List<String>? categories,
  }) {
    return CreateCustomQuizState(
      quizName: quizName ?? this.quizName,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      numberOfQuestions: numberOfQuestions ?? this.numberOfQuestions,
      difficultyLevel: difficultyLevel ?? this.difficultyLevel,
      categories: categories ?? this.categories,
    );
  }

  bool get isValid => quizName.isNotEmpty && selectedCategory != null;

  @override
  List<Object?> get props => [
        quizName,
        selectedCategory,
        numberOfQuestions,
        difficultyLevel,
        categories,
      ];
}

