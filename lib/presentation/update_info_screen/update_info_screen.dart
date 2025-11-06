import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/update_info_bloc.dart';
import 'bloc/update_info_state.dart';
import 'bloc/update_info_event.dart';

class UpdateInfoScreen extends StatelessWidget {
  const UpdateInfoScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<UpdateInfoBloc>(
      create: (context) => UpdateInfoBloc(UpdateInfoState())
        ..add(UpdateInfoInitialEvent()),
      child: const UpdateInfoScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              const Color(0xFFFFF5F0),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _Header(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 32.h),
                        _AddressSection(),
                        SizedBox(height: 24.h),
                        _PaymentSection(),
                        SizedBox(height: 24.h),
                      ],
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
                "Update Info",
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

class _AddressSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdateInfoBloc, UpdateInfoState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Address",
              style: TextStyle(
                fontSize: 20.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.h),
                border: Border.all(
                  color: appTheme.black_900.withOpacity(0.08),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
                      child: Text(
                        state.address,
                        style: TextStyle(
                          fontSize: 16.fSize,
                          fontFamily: 'Inter',
                          color: appTheme.black_900,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 12.h),
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<UpdateInfoBloc>().add(EditAddressPressedEvent());
                        NavigatorService.pushNamed(AppRoutes.editAddressScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appTheme.red_700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
                        elevation: 0,
                        minimumSize: Size(0, 0),
                      ),
                      child: Text(
                        "Edit",
                        style: TextStyle(
                          fontSize: 14.fSize,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PaymentSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdateInfoBloc, UpdateInfoState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Payment",
              style: TextStyle(
                fontSize: 20.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.h),
                border: Border.all(
                  color: appTheme.black_900.withOpacity(0.08),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
                      child: Text(
                        state.paymentInfo,
                        style: TextStyle(
                          fontSize: 16.fSize,
                          fontFamily: 'Inter',
                          color: appTheme.black_900,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 12.h),
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<UpdateInfoBloc>().add(EditPaymentPressedEvent());
                        NavigatorService.pushNamed(AppRoutes.editCardScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appTheme.red_700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.h),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
                        elevation: 0,
                        minimumSize: Size(0, 0),
                      ),
                      child: Text(
                        "Edit",
                        style: TextStyle(
                          fontSize: 14.fSize,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

