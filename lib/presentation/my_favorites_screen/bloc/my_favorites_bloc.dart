import 'package:flutter_bloc/flutter_bloc.dart';
import 'my_favorites_event.dart';
import 'my_favorites_state.dart';

class MyFavoritesBloc extends Bloc<MyFavoritesEvent, MyFavoritesState> {
  MyFavoritesBloc(MyFavoritesState initialState) : super(initialState) {
    on<MyFavoritesInitialEvent>(_onMyFavoritesInitialEvent);
  }

  void _onMyFavoritesInitialEvent(
    MyFavoritesInitialEvent event,
    Emitter<MyFavoritesState> emit,
  ) {
    emit(state);
  }
}

