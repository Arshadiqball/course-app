import 'package:equatable/equatable.dart';

abstract class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object?> get props => [];
}

class CheckoutInitialEvent extends CheckoutEvent {}

class RemoveItemEvent extends CheckoutEvent {
  final String itemId;

  const RemoveItemEvent(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class PaymentMethodChangedEvent extends CheckoutEvent {
  final String paymentMethod;

  const PaymentMethodChangedEvent(this.paymentMethod);

  @override
  List<Object?> get props => [paymentMethod];
}

class PayButtonPressedEvent extends CheckoutEvent {}

class ShowSuccessDialogEvent extends CheckoutEvent {}

class HideSuccessDialogEvent extends CheckoutEvent {}

