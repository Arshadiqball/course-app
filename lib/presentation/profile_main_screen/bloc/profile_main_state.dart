import 'package:equatable/equatable.dart';

class ProfileMainState extends Equatable {
  final bool isDarkMode;

  const ProfileMainState({
    this.isDarkMode = false,
  });

  ProfileMainState copyWith({
    bool? isDarkMode,
  }) {
    return ProfileMainState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  @override
  List<Object?> get props => [isDarkMode];
}

