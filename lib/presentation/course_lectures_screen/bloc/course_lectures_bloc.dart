import '../../../core/app_export.dart';

part 'course_lectures_event.dart';
part 'course_lectures_state.dart';

class CourseLecturesBloc extends Bloc<CourseLecturesEvent, CourseLecturesState> {
  CourseLecturesBloc(CourseLecturesState initialState) : super(initialState) {
    on<CourseLecturesInitialEvent>(_onInitialize);
    on<SelectLessonEvent>(_onSelectLesson);
    on<ToggleMarkCompleteEvent>(_onToggleMarkComplete);
  }

  _onInitialize(
    CourseLecturesInitialEvent event,
    Emitter<CourseLecturesState> emit,
  ) async {
    emit(state.copyWith(
      selectedLessonIndex: 0,
      isMarkedComplete: false,
    ));
  }

  _onSelectLesson(
    SelectLessonEvent event,
    Emitter<CourseLecturesState> emit,
  ) async {
    emit(state.copyWith(selectedLessonIndex: event.index));
  }

  _onToggleMarkComplete(
    ToggleMarkCompleteEvent event,
    Emitter<CourseLecturesState> emit,
  ) async {
    emit(state.copyWith(isMarkedComplete: !(state.isMarkedComplete ?? false)));
  }
}

