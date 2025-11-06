import 'package:equatable/equatable.dart';

class MyFavoritesState extends Equatable {
  final int favoriteCount;

  const MyFavoritesState({
    this.favoriteCount = 12,
  });

  MyFavoritesState copyWith({
    int? favoriteCount,
  }) {
    return MyFavoritesState(
      favoriteCount: favoriteCount ?? this.favoriteCount,
    );
  }

  @override
  List<Object?> get props => [favoriteCount];
}

