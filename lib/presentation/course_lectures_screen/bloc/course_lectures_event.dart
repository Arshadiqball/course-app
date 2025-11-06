part of 'course_lectures_bloc.dart';

abstract class CourseLecturesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CourseLecturesInitialEvent extends CourseLecturesEvent {}

class SelectLessonEvent extends CourseLecturesEvent {
  final int index;
  SelectLessonEvent(this.index);
  @override
  List<Object?> get props => [index];
}

class ToggleMarkCompleteEvent extends CourseLecturesEvent {}

