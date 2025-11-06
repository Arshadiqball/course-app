import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomButton - A reusable button component with customizable styling
 * 
 * This component provides a flexible button implementation that supports:
 * - Custom text content and styling
 * - Configurable background and text colors
 * - Adjustable border radius and padding
 * - Responsive design with proper scaling
 * - Material Design interactions and accessibility
 * 
 * @param text - The button label text
 * @param onPressed - Callback function when button is tapped
 * @param backgroundColor - Button background color
 * @param textColor - Button text color
 * @param borderRadius - Corner radius for rounded edges
 * @param padding - Internal padding around button content
 * @param margin - External margin around button
 * @param width - Button width constraint
 * @param height - Button height constraint
 * @param fontSize - Text font size
 * @param fontWeight - Text font weight
 * @param fontFamily - Text font family
 */
class CustomButton extends StatelessWidget {
  CustomButton({
    Key? key,
    this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.fontSize,
    this.fontWeight,
    this.fontFamily,
  }) : super(key: key);

  /// The text to display on the button
  final String? text;

  /// Callback function when the button is pressed
  final VoidCallback? onPressed;

  /// Background color of the button
  final Color? backgroundColor;

  /// Color of the button text
  final Color? textColor;

  /// Border radius for rounded corners
  final double? borderRadius;

  /// Padding inside the button
  final EdgeInsets? padding;

  /// Margin outside the button
  final EdgeInsets? margin;

  /// Width of the button
  final double? width;

  /// Height of the button
  final double? height;

  /// Font size of the button text
  final double? fontSize;

  /// Font weight of the button text
  final FontWeight? fontWeight;

  /// Font family of the button text
  final String? fontFamily;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height ?? 41.h,
      margin: margin ?? EdgeInsets.only(bottom: 12.h),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Color(0xFFFFFFFF),
          foregroundColor: textColor ?? Color(0xFFC23332),
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: 30.h,
                vertical: 10.h,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 22.h),
          ),
          elevation: 0,
        ),
        child: Text(
          text ?? "Login",
          style: TextStyleHelper.instance.textStyle6
              .copyWith(color: textColor ?? Color(0xFFC23332)),
        ),
      ),
    );
  }
}
