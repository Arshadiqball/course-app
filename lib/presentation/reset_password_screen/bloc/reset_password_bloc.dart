import '../../../core/app_export.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  ResetPasswordBloc(ResetPasswordState initialState) : super(initialState) {
    on<ResetPasswordInitialEvent>(_onInitialize);
    on<MobileNumberChangedEvent>(_onMobileNumberChanged);
  }

  _onInitialize(
    ResetPasswordInitialEvent event,
    Emitter<ResetPasswordState> emit,
  ) async {}

  _onMobileNumberChanged(
    MobileNumberChangedEvent event,
    Emitter<ResetPasswordState> emit,
  ) async {
    emit(state.copyWith(mobileNumber: event.value));
  }
}

