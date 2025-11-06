import 'package:equatable/equatable.dart';

abstract class UpdateInfoEvent extends Equatable {
  const UpdateInfoEvent();

  @override
  List<Object?> get props => [];
}

class UpdateInfoInitialEvent extends UpdateInfoEvent {}

class AddressChangedEvent extends UpdateInfoEvent {
  final String address;

  const AddressChangedEvent(this.address);

  @override
  List<Object?> get props => [address];
}

class PaymentInfoChangedEvent extends UpdateInfoEvent {
  final String paymentInfo;

  const PaymentInfoChangedEvent(this.paymentInfo);

  @override
  List<Object?> get props => [paymentInfo];
}

class EditAddressPressedEvent extends UpdateInfoEvent {}

class EditPaymentPressedEvent extends UpdateInfoEvent {}

