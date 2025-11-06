import 'package:flutter/material.dart';
import '../core/app_export.dart';

class PasswordUpdatedDialog extends StatelessWidget {
  final VoidCallback? onConfirm;

  const PasswordUpdatedDialog({Key? key, this.onConfirm}) : super(key: key);

  static void show(BuildContext context, {VoidCallback? onConfirm}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PasswordUpdatedDialog(onConfirm: onConfirm),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.h),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 24.h),
            Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 80.h,
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '👍',
                      style: TextStyle(fontSize: 40.h),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.h),
              child: Column(
                children: [
                  Text(
                    "Password has been updated",
                    style: TextStyle(
                      fontSize: 20.fSize,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: appTheme.black_900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Please press sign in to continue",
                    style: TextStyle(
                      fontSize: 14.fSize,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: appTheme.gray_800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.h),
              child: SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onConfirm?.call();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appTheme.red_700,
                    foregroundColor: appTheme.white_A700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.h),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Confirm",
                    style: TextStyle(
                      color: appTheme.white_A700,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.fSize,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

