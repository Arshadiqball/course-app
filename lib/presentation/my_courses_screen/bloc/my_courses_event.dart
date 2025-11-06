part of 'my_courses_bloc.dart';

abstract class MyCoursesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MyCoursesInitialEvent extends MyCoursesEvent {}

class ChangeTabEvent extends MyCoursesEvent {
  final String tab;
  ChangeTabEvent(this.tab);
  @override
  List<Object?> get props => [tab];
}

class SearchChangedEvent extends MyCoursesEvent {
  final String query;
  SearchChangedEvent(this.query);
  @override
  List<Object?> get props => [query];
}

