import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_main_event.dart';
import 'profile_main_state.dart';

class ProfileMainBloc extends Bloc<ProfileMainScreenEvent, ProfileMainState> {
  ProfileMainBloc(ProfileMainState initialState) : super(initialState) {
    on<ProfileInitialEvent>(_onProfileInitialEvent);
    on<ToggleDarkModeEvent>(_onToggleDarkModeEvent);
  }

  void _onProfileInitialEvent(
    ProfileInitialEvent event,
    Emitter<ProfileMainState> emit,
  ) {
    emit(state);
  }

  void _onToggleDarkModeEvent(
    ToggleDarkModeEvent event,
    Emitter<ProfileMainState> emit,
  ) {
    emit(state.copyWith(isDarkMode: event.value));
  }
}

