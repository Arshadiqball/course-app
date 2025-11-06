part of 'my_courses_bloc.dart';

class MyCoursesState extends Equatable {
  final String? selectedTab;
  final String? searchQuery;

  MyCoursesState({
    this.selectedTab,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [selectedTab, searchQuery];

  MyCoursesState copyWith({
    String? selectedTab,
    String? searchQuery,
  }) {
    return MyCoursesState(
      selectedTab: selectedTab ?? this.selectedTab,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

