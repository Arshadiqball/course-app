part of 'course_buy_bloc.dart';

class CourseBuyState extends Equatable {
  final bool? isBookmarked;

  CourseBuyState({this.isBookmarked});

  @override
  List<Object?> get props => [isBookmarked];

  CourseBuyState copyWith({bool? isBookmarked}) {
    return CourseBuyState(
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}

