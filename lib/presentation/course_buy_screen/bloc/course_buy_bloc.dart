import '../../../core/app_export.dart';

part 'course_buy_event.dart';
part 'course_buy_state.dart';

class CourseBuyBloc extends Bloc<CourseBuyEvent, CourseBuyState> {
  CourseBuyBloc(CourseBuyState initialState) : super(initialState) {
    on<CourseBuyInitialEvent>(_onInitialize);
    on<ToggleBookmarkEvent>(_onToggleBookmark);
  }

  _onInitialize(
    CourseBuyInitialEvent event,
    Emitter<CourseBuyState> emit,
  ) async {}

  _onToggleBookmark(
    ToggleBookmarkEvent event,
    Emitter<CourseBuyState> emit,
  ) async {
    emit(state.copyWith(isBookmarked: !(state.isBookmarked ?? false)));
  }
}

