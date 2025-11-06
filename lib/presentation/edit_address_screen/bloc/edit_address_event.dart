import 'package:equatable/equatable.dart';

abstract class EditAddressEvent extends Equatable {
  const EditAddressEvent();

  @override
  List<Object?> get props => [];
}

class EditAddressInitialEvent extends EditAddressEvent {}

class StreetAddressChangedEvent extends EditAddressEvent {
  final String streetAddress;

  const StreetAddressChangedEvent(this.streetAddress);

  @override
  List<Object?> get props => [streetAddress];
}

class CityChangedEvent extends EditAddressEvent {
  final String city;

  const CityChangedEvent(this.city);

  @override
  List<Object?> get props => [city];
}

class StateChangedEvent extends EditAddressEvent {
  final String state;

  const StateChangedEvent(this.state);

  @override
  List<Object?> get props => [state];
}

class ZipCodeChangedEvent extends EditAddressEvent {
  final String zipCode;

  const ZipCodeChangedEvent(this.zipCode);

  @override
  List<Object?> get props => [zipCode];
}

class SaveAddressPressedEvent extends EditAddressEvent {}

