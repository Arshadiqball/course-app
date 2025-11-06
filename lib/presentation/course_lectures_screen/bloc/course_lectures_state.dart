part of 'course_lectures_bloc.dart';

class CourseLecturesState extends Equatable {
  final int? selectedLessonIndex;
  final bool? isMarkedComplete;

  CourseLecturesState({
    this.selectedLessonIndex,
    this.isMarkedComplete,
  });

  @override
  List<Object?> get props => [selectedLessonIndex, isMarkedComplete];

  CourseLecturesState copyWith({
    int? selectedLessonIndex,
    bool? isMarkedComplete,
  }) {
    return CourseLecturesState(
      selectedLessonIndex: selectedLessonIndex ?? this.selectedLessonIndex,
      isMarkedComplete: isMarkedComplete ?? this.isMarkedComplete,
    );
  }
}

