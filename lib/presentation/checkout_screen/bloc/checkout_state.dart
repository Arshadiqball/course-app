import 'package:equatable/equatable.dart';

class CartItem {
  final String id;
  final String title;
  final String instructor;
  final String price;
  final String imageUrl;

  CartItem({
    required this.id,
    required this.title,
    required this.instructor,
    required this.price,
    required this.imageUrl,
  });
}

class CheckoutState extends Equatable {
  final List<CartItem> cartItems;
  final String selectedPaymentMethod;
  final double total;
  final double shippingFee;
  final double discount;
  final bool showSuccessDialog;

  const CheckoutState({
    this.cartItems = const [],
    this.selectedPaymentMethod = "VISA",
    this.total = 0.0,
    this.shippingFee = 0.0,
    this.discount = 0.0,
    this.showSuccessDialog = false,
  });

  double get subtotal => total + shippingFee - discount;
  int get itemCount => cartItems.length;

  CheckoutState copyWith({
    List<CartItem>? cartItems,
    String? selectedPaymentMethod,
    double? total,
    double? shippingFee,
    double? discount,
    bool? showSuccessDialog,
  }) {
    return CheckoutState(
      cartItems: cartItems ?? this.cartItems,
      selectedPaymentMethod: selectedPaymentMethod ?? this.selectedPaymentMethod,
      total: total ?? this.total,
      shippingFee: shippingFee ?? this.shippingFee,
      discount: discount ?? this.discount,
      showSuccessDialog: showSuccessDialog ?? this.showSuccessDialog,
    );
  }

  @override
  List<Object?> get props => [cartItems, selectedPaymentMethod, total, shippingFee, discount, showSuccessDialog];
}

