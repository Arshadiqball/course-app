import 'package:flutter_bloc/flutter_bloc.dart';
import 'update_info_event.dart';
import 'update_info_state.dart';

class UpdateInfoBloc extends Bloc<UpdateInfoEvent, UpdateInfoState> {
  UpdateInfoBloc(UpdateInfoState initialState) : super(initialState) {
    on<UpdateInfoInitialEvent>(_onUpdateInfoInitialEvent);
    on<AddressChangedEvent>(_onAddressChangedEvent);
    on<PaymentInfoChangedEvent>(_onPaymentInfoChangedEvent);
    on<EditAddressPressedEvent>(_onEditAddressPressedEvent);
    on<EditPaymentPressedEvent>(_onEditPaymentPressedEvent);
  }

  void _onUpdateInfoInitialEvent(
    UpdateInfoInitialEvent event,
    Emitter<UpdateInfoState> emit,
  ) {
    emit(state);
  }

  void _onAddressChangedEvent(
    AddressChangedEvent event,
    Emitter<UpdateInfoState> emit,
  ) {
    emit(state.copyWith(address: event.address));
  }

  void _onPaymentInfoChangedEvent(
    PaymentInfoChangedEvent event,
    Emitter<UpdateInfoState> emit,
  ) {
    emit(state.copyWith(paymentInfo: event.paymentInfo));
  }

  void _onEditAddressPressedEvent(
    EditAddressPressedEvent event,
    Emitter<UpdateInfoState> emit,
  ) {
    // Handle address edit - could open a dialog or navigate to edit screen
    emit(state);
  }

  void _onEditPaymentPressedEvent(
    EditPaymentPressedEvent event,
    Emitter<UpdateInfoState> emit,
  ) {
    // Handle payment edit - could open a dialog or navigate to edit screen
    emit(state);
  }
}

