import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc(ProfileState initialState) : super(initialState) {
    on<ProfileInitialEvent>(_onProfileInitialEvent);
    on<ToggleDarkModeEvent>(_onToggleDarkModeEvent);
  }

  void _onProfileInitialEvent(
    ProfileInitialEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(state);
  }

  void _onToggleDarkModeEvent(
    ToggleDarkModeEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(state.copyWith(isDarkMode: event.value));
  }
}

