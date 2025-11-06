import 'package:flutter_bloc/flutter_bloc.dart';
import 'edit_card_event.dart';
import 'edit_card_state.dart';

class EditCardBloc extends Bloc<EditCardEvent, EditCardState> {
  EditCardBloc(EditCardState initialState) : super(initialState) {
    on<EditCardInitialEvent>(_onEditCardInitialEvent);
    on<CardNameChangedEvent>(_onCardNameChangedEvent);
    on<CardHolderChangedEvent>(_onCardHolderChangedEvent);
    on<CcvChangedEvent>(_onCcvChangedEvent);
    on<ExpChangedEvent>(_onExpChangedEvent);
    on<SaveCardPressedEvent>(_onSaveCardPressedEvent);
  }

  void _onEditCardInitialEvent(
    EditCardInitialEvent event,
    Emitter<EditCardState> emit,
  ) {
    emit(state);
  }

  void _onCardNameChangedEvent(
    CardNameChangedEvent event,
    Emitter<EditCardState> emit,
  ) {
    emit(state.copyWith(cardName: event.cardName));
  }

  void _onCardHolderChangedEvent(
    CardHolderChangedEvent event,
    Emitter<EditCardState> emit,
  ) {
    emit(state.copyWith(cardHolder: event.cardHolder));
  }

  void _onCcvChangedEvent(
    CcvChangedEvent event,
    Emitter<EditCardState> emit,
  ) {
    emit(state.copyWith(ccv: event.ccv));
  }

  void _onExpChangedEvent(
    ExpChangedEvent event,
    Emitter<EditCardState> emit,
  ) {
    emit(state.copyWith(exp: event.exp));
  }

  void _onSaveCardPressedEvent(
    SaveCardPressedEvent event,
    Emitter<EditCardState> emit,
  ) {
    // Handle save card logic here
    emit(state);
  }
}

