import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  final bool isDarkMode;

  const ProfileState({
    this.isDarkMode = false,
  });

  ProfileState copyWith({
    bool? isDarkMode,
  }) {
    return ProfileState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  @override
  List<Object?> get props => [isDarkMode];
}

