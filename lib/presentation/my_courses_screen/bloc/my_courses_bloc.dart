import '../../../core/app_export.dart';

part 'my_courses_event.dart';
part 'my_courses_state.dart';

class MyCoursesBloc extends Bloc<MyCoursesEvent, MyCoursesState> {
  MyCoursesBloc(MyCoursesState initialState) : super(initialState) {
    on<MyCoursesInitialEvent>(_onInitialize);
    on<ChangeTabEvent>(_onChangeTab);
    on<SearchChangedEvent>(_onSearchChanged);
  }

  _onInitialize(
    MyCoursesInitialEvent event,
    Emitter<MyCoursesState> emit,
  ) async {
    emit(state.copyWith(
      selectedTab: 'All Courses',
      searchQuery: '',
    ));
  }

  _onChangeTab(
    ChangeTabEvent event,
    Emitter<MyCoursesState> emit,
  ) async {
    emit(state.copyWith(selectedTab: event.tab));
  }

  _onSearchChanged(
    SearchChangedEvent event,
    Emitter<MyCoursesState> emit,
  ) async {
    emit(state.copyWith(searchQuery: event.query));
  }
}

