import 'dart:async';
import '../../../core/app_export.dart';

part 'verification_code_event.dart';
part 'verification_code_state.dart';

class VerificationCodeBloc extends Bloc<VerificationCodeEvent, VerificationCodeState> {
  Timer? _resendTimer;
  
  VerificationCodeBloc(VerificationCodeState initialState) : super(initialState) {
    on<VerificationCodeInitialEvent>(_onInitialize);
    on<CodeDigitChangedEvent>(_onCodeDigitChanged);
    on<ResendCodeEvent>(_onResendCode);
    on<TimerTickEvent>(_onTimerTick);
    on<DialogShownEvent>(_onDialogShown);
  }

  @override
  Future<void> close() {
    _resendTimer?.cancel();
    return super.close();
  }

  _onInitialize(
    VerificationCodeInitialEvent event,
    Emitter<VerificationCodeState> emit,
  ) async {
    emit(state.copyWith(
      code: ['', '', '', ''],
      resendTimer: 35,
      canResend: false,
      dialogShown: false,
    ));
    _startTimer(emit);
  }

  _onDialogShown(
    DialogShownEvent event,
    Emitter<VerificationCodeState> emit,
  ) async {
    emit(state.copyWith(dialogShown: true));
  }

  _onCodeDigitChanged(
    CodeDigitChangedEvent event,
    Emitter<VerificationCodeState> emit,
  ) async {
    final newCode = List<String>.from(state.code ?? ['', '', '', '']);
    if (event.index >= 0 && event.index < 4) {
      newCode[event.index] = event.digit;
    }
    emit(state.copyWith(code: newCode));
  }

  _onResendCode(
    ResendCodeEvent event,
    Emitter<VerificationCodeState> emit,
  ) async {
    if (state.canResend == true) {
      emit(state.copyWith(
        code: ['', '', '', ''],
        resendTimer: 35,
        canResend: false,
        dialogShown: false,
      ));
      _startTimer(emit);
    }
  }

  _onTimerTick(
    TimerTickEvent event,
    Emitter<VerificationCodeState> emit,
  ) async {
    final currentTimer = state.resendTimer ?? 0;
    if (currentTimer > 0) {
      emit(state.copyWith(
        resendTimer: currentTimer - 1,
        canResend: false,
      ));
    } else {
      emit(state.copyWith(canResend: true));
      _resendTimer?.cancel();
    }
  }

  void _startTimer(Emitter<VerificationCodeState> emit) {
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      add(TimerTickEvent());
    });
  }
}

