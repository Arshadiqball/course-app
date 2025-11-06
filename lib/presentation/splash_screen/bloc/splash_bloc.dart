import '../../../core/app_export.dart';
import '../models/splash_model.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(SplashState initialState) : super(initialState) {
    on<SplashInitialEvent>(_onInitialize);
  }

  _onInitialize(
    SplashInitialEvent event,
    Emitter<SplashState> emit,
  ) async {
    // Start logo animation
    emit(state.copyWith(logoScale: 0.8));

    await Future.delayed(Duration(milliseconds: 500));

    // Scale up logo
    emit(state.copyWith(logoScale: 1.0));

    await Future.delayed(Duration(milliseconds: 2000));

    // Navigate to next screen
    emit(state.copyWith(shouldNavigate: true));
  }
}
