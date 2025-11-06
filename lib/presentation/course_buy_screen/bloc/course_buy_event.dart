part of 'course_buy_bloc.dart';

abstract class CourseBuyEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CourseBuyInitialEvent extends CourseBuyEvent {}

class ToggleBookmarkEvent extends CourseBuyEvent {}

