import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import 'bloc/reset_password_bloc.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<ResetPasswordBloc>(
      create: (context) => ResetPasswordBloc(ResetPasswordState())
        ..add(ResetPasswordInitialEvent()),
      child: const ResetPasswordScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF5D1D4), Color(0xFFF9E9EA)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 18.h, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _BackButton(),
                        SizedBox(height: 18.h),
                        Center(
                          child: Container(
                            width: 100.h,
                            height: 100.h,
                            decoration: BoxDecoration(
                              color: appTheme.red_700,
                              borderRadius: BorderRadius.circular(24.h),
                            ),
                            child: Center(
                              child: Icon(Icons.medical_information,
                                  color: appTheme.white_A700, size: 40.h),
                            ),
                          ),
                        ),
                        SizedBox(height: 18.h),
                        Center(
                          child: Text(
                            "Reset your Password",
                            style: TextStyle(
                              fontSize: 28.fSize,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: appTheme.black_900,
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Center(
                          child: Text(
                            "We need your Phone number so we can\nsend you the password reset code.",
                            style: TextStyle(
                              fontSize: 14.fSize,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: appTheme.gray_800,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: 32.h),
                        _ResetPasswordForm(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: () => NavigatorService.goBack(),
        child: Container(
          width: 56.h,
          height: 56.h,
          decoration: BoxDecoration(
            color: appTheme.white_A700.withOpacity(0.7),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.chevron_left, size: 30.h, color: appTheme.black_900),
        ),
      ),
    );
  }
}

class _ResetPasswordForm extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  _ResetPasswordForm();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _MobileNumberInput(
                onChanged: (v) => context
                    .read<ResetPasswordBloc>()
                    .add(MobileNumberChangedEvent(v)),
              ),
              SizedBox(height: 24.h),
              _SendCodeButton(
                onTap: () => NavigatorService.pushNamed(AppRoutes.verificationCodeScreen),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MobileNumberInput extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const _MobileNumberInput({this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        filled: true,
        fillColor: appTheme.white_A700,
        hintText: "Mobile Number",
        prefixIcon: Icon(Icons.phone_outlined),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.black_900.withOpacity(0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.black_900.withOpacity(0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.red_700, width: 1.5),
        ),
      ),
      style: TextStyle(fontFamily: 'Inter', fontSize: 16.fSize),
    );
  }
}

class _SendCodeButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SendCodeButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.h,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.red_700,
          foregroundColor: appTheme.white_A700,
          shape: const StadiumBorder(),
          elevation: 0,
          padding: EdgeInsets.symmetric(vertical: 16.h),
        ),
        child: Text(
          "Send Code",
          style: TextStyle(
            color: appTheme.white_A700,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 18.fSize,
          ),
        ),
      ),
    );
  }
}

