import 'package:flutter_bloc/flutter_bloc.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc(CheckoutState initialState) : super(initialState) {
    on<CheckoutInitialEvent>(_onCheckoutInitialEvent);
    on<RemoveItemEvent>(_onRemoveItemEvent);
    on<PaymentMethodChangedEvent>(_onPaymentMethodChangedEvent);
    on<PayButtonPressedEvent>(_onPayButtonPressedEvent);
    on<ShowSuccessDialogEvent>(_onShowSuccessDialogEvent);
    on<HideSuccessDialogEvent>(_onHideSuccessDialogEvent);
  }

  void _onCheckoutInitialEvent(
    CheckoutInitialEvent event,
    Emitter<CheckoutState> emit,
  ) {
    // Demo cart items
    final demoItems = [
      CartItem(
        id: '1',
        title: 'Free Demo Class- OMFS...',
        instructor: 'Dr Sehrish Liaqat',
        price: '\$212.99',
        imageUrl: 'https://images.unsplash.com/photo-1551601651-2a8555f1a136?w=200&q=80',
      ),
      CartItem(
        id: '2',
        title: 'Leading FCPS Specialists...',
        instructor: 'Dr Sehrish Liaqat',
        price: '\$162.99',
        imageUrl: 'https://images.unsplash.com/photo-1581056771107-24ca5f033842?w=200&q=80',
      ),
    ];
    
    // Total for 9 items (as shown in the design)
    final total = 1014.95;
    emit(state.copyWith(
      cartItems: demoItems,
      total: total,
    ));
  }

  void _onRemoveItemEvent(
    RemoveItemEvent event,
    Emitter<CheckoutState> emit,
  ) {
    final updatedItems = state.cartItems.where((item) => item.id != event.itemId).toList();
    final newTotal = updatedItems.isEmpty ? 0.0 : state.total - 200.0; // Simplified calculation
    emit(state.copyWith(
      cartItems: updatedItems,
      total: newTotal,
    ));
  }

  void _onPaymentMethodChangedEvent(
    PaymentMethodChangedEvent event,
    Emitter<CheckoutState> emit,
  ) {
    emit(state.copyWith(selectedPaymentMethod: event.paymentMethod));
  }

  void _onPayButtonPressedEvent(
    PayButtonPressedEvent event,
    Emitter<CheckoutState> emit,
  ) {
    // Show success dialog
    emit(state.copyWith(showSuccessDialog: true));
  }

  void _onShowSuccessDialogEvent(
    ShowSuccessDialogEvent event,
    Emitter<CheckoutState> emit,
  ) {
    emit(state.copyWith(showSuccessDialog: true));
  }

  void _onHideSuccessDialogEvent(
    HideSuccessDialogEvent event,
    Emitter<CheckoutState> emit,
  ) {
    emit(state.copyWith(showSuccessDialog: false));
  }
}

