import 'package:flutter_bloc/flutter_bloc.dart';
import 'edit_address_event.dart';
import 'edit_address_state.dart';

class EditAddressBloc extends Bloc<EditAddressEvent, EditAddressState> {
  EditAddressBloc(EditAddressState initialState) : super(initialState) {
    on<EditAddressInitialEvent>(_onEditAddressInitialEvent);
    on<StreetAddressChangedEvent>(_onStreetAddressChangedEvent);
    on<CityChangedEvent>(_onCityChangedEvent);
    on<StateChangedEvent>(_onStateChangedEvent);
    on<ZipCodeChangedEvent>(_onZipCodeChangedEvent);
    on<SaveAddressPressedEvent>(_onSaveAddressPressedEvent);
  }

  void _onEditAddressInitialEvent(
    EditAddressInitialEvent event,
    Emitter<EditAddressState> emit,
  ) {
    emit(state);
  }

  void _onStreetAddressChangedEvent(
    StreetAddressChangedEvent event,
    Emitter<EditAddressState> emit,
  ) {
    emit(state.copyWith(streetAddress: event.streetAddress));
  }

  void _onCityChangedEvent(
    CityChangedEvent event,
    Emitter<EditAddressState> emit,
  ) {
    emit(state.copyWith(city: event.city));
  }

  void _onStateChangedEvent(
    StateChangedEvent event,
    Emitter<EditAddressState> emit,
  ) {
    emit(state.copyWith(state: event.state));
  }

  void _onZipCodeChangedEvent(
    ZipCodeChangedEvent event,
    Emitter<EditAddressState> emit,
  ) {
    emit(state.copyWith(zipCode: event.zipCode));
  }

  void _onSaveAddressPressedEvent(
    SaveAddressPressedEvent event,
    Emitter<EditAddressState> emit,
  ) {
    // Handle save address logic here
    emit(state);
  }
}

