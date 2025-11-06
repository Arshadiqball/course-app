import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/checkout_bloc.dart';
import 'bloc/checkout_state.dart';
import 'bloc/checkout_event.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<CheckoutBloc>(
      create: (context) => CheckoutBloc(CheckoutState())
        ..add(CheckoutInitialEvent()),
      child: const CheckoutScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFFFF5F0),
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    _Header(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 18.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 16.h),
                              _ProductList(),
                              SizedBox(height: 24.h),
                              _ShippingAddress(),
                              SizedBox(height: 24.h),
                              _ShippingInformation(),
                              SizedBox(height: 24.h),
                              _OrderSummary(),
                              SizedBox(height: 24.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                    _PayButton(),
                  ],
                ),
                if (state.showSuccessDialog) _SuccessDialog(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 12.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => NavigatorService.goBack(),
            child: Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                color: appTheme.grey200,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chevron_left, size: 24.h, color: appTheme.black_900),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "Checkout",
                style: TextStyle(
                  fontSize: 22.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
            ),
          ),
          SizedBox(width: 40.h),
        ],
      ),
    );
  }
}

class _ProductList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        return Column(
          children: [
            ...state.cartItems.map((item) => Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: _ProductItem(item: item),
                )),
          ],
        );
      },
    );
  }
}

class _ProductItem extends StatelessWidget {
  final CartItem item;

  const _ProductItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 80.h,
          height: 80.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.h),
            color: appTheme.grey200,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.h),
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: appTheme.grey200,
                  child: Icon(Icons.image, size: 40.h, color: appTheme.gray_800),
                );
              },
            ),
          ),
        ),
        SizedBox(width: 12.h),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Text(
                item.instructor,
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontFamily: 'Inter',
                  color: appTheme.gray_800,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                item.price,
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.red_700,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            context.read<CheckoutBloc>().add(RemoveItemEvent(item.id));
          },
          child: Container(
            width: 36.h,
            height: 36.h,
            decoration: BoxDecoration(
              color: appTheme.red_700,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.shopping_cart, size: 20.h, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _ShippingAddress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Shipping Address",
          style: TextStyle(
            fontSize: 18.fSize,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: appTheme.black_900,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.h),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "2715 Ash Dr. San Jose, South Dakota 83475",
                  style: TextStyle(
                    fontSize: 16.fSize,
                    fontFamily: 'Inter',
                    color: appTheme.black_900,
                  ),
                ),
              ),
              Icon(Icons.keyboard_arrow_down, size: 24.h, color: appTheme.gray_800),
            ],
          ),
        ),
      ],
    );
  }
}

class _ShippingInformation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Shipping Information",
              style: TextStyle(
                fontSize: 18.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(16.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.h),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2196F3),
                      borderRadius: BorderRadius.circular(6.h),
                    ),
                    child: Text(
                      "VISA",
                      style: TextStyle(
                        fontSize: 12.fSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 16.h),
                  Expanded(
                    child: Text(
                      "**** **** **** 2143",
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontFamily: 'Inter',
                        color: appTheme.black_900,
                      ),
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, size: 24.h, color: appTheme.gray_800),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _OrderSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Order Summary",
              style: TextStyle(
                fontSize: 18.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 16.h),
            _SummaryRow(
              label: "Total (9 items)",
              value: _formatPrice(state.total),
            ),
            SizedBox(height: 8.h),
            _SummaryRow(
              label: "Shipping Fee",
              value: "\$.0.00",
            ),
            SizedBox(height: 8.h),
            _SummaryRow(
              label: "Discount",
              value: "\$.0.00",
            ),
            SizedBox(height: 12.h),
            Divider(color: appTheme.grey200, thickness: 1),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Sub Total",
                  style: TextStyle(
                    fontSize: 18.fSize,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: appTheme.black_900,
                  ),
                ),
                Text(
                  _formatPrice(state.subtotal),
                  style: TextStyle(
                    fontSize: 18.fSize,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: appTheme.black_900,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

String _formatPrice(double price) {
  final parts = price.toStringAsFixed(2).split('.');
  final integerPart = parts[0];
  final decimalPart = parts[1];
  
  String formatted = '';
  for (int i = integerPart.length - 1; i >= 0; i--) {
    formatted = integerPart[i] + formatted;
    if ((integerPart.length - i) % 3 == 0 && i > 0) {
      formatted = ',' + formatted;
    }
  }
  
  return "\$$formatted.$decimalPart";
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.fSize,
            fontFamily: 'Inter',
            color: appTheme.gray_800,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.fSize,
            fontFamily: 'Inter',
            color: appTheme.black_900,
          ),
        ),
      ],
    );
  }
}

class _PayButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        // Handle navigation after successful payment
      },
      child: Container(
        padding: EdgeInsets.all(18.h),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              context.read<CheckoutBloc>().add(PayButtonPressedEvent());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: appTheme.red_700,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.h),
              ),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              elevation: 0,
            ),
            child: Text(
              "Place Order",
              style: TextStyle(
                fontSize: 18.fSize,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SuccessDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.5),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Center(
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 24.h),
                padding: EdgeInsets.only(
                  top: 60.h,
                  left: 24.h,
                  right: 24.h,
                  bottom: 24.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.h),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 20.h),
                    // Title
                    Text(
                      "Order Placed Successfully",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22.fSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: appTheme.black_900,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    // Subtitle
                    Text(
                      "You will receive an email confirmation",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontFamily: 'Inter',
                        color: appTheme.gray_800,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    // Continue Shopping Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<CheckoutBloc>().add(HideSuccessDialogEvent());
                          NavigatorService.pushNamed(AppRoutes.homeScreen);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appTheme.red_700,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.h),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          elevation: 0,
                        ),
                        child: Text(
                          "Continue Shopping",
                          style: TextStyle(
                            fontSize: 18.fSize,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Thumbs up emoji in circular background (overlapping top)
              Positioned(
                top: -40.h,
                child: Container(
                  width: 80.h,
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '👍',
                      style: TextStyle(fontSize: 50.h),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

