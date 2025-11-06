import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/change_password_bloc.dart';
import 'bloc/change_password_state.dart';
import 'bloc/change_password_event.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<ChangePasswordBloc>(
      create: (context) => ChangePasswordBloc(ChangePasswordState())
        ..add(ChangePasswordInitialEvent()),
      child: const ChangePasswordScreen(),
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
                      children: [
                        SizedBox(height: 40.h),
                        _PasswordForm(),
                        SizedBox(height: 32.h),
                        _ConfirmButton(),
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
                "Change Password",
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

class _PasswordForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordBloc, ChangePasswordState>(
      builder: (context, state) {
        return Column(
          children: [
            _PasswordInput(
              hint: "Password",
              obscureText: state.obscurePassword,
              onChanged: (v) =>
                  context.read<ChangePasswordBloc>().add(PasswordChangedEvent(v)),
              onToggleVisibility: () =>
                  context.read<ChangePasswordBloc>().add(TogglePasswordVisibilityEvent()),
            ),
            SizedBox(height: 16.h),
            _PasswordInput(
              hint: "Confirm Password",
              obscureText: state.obscureConfirmPassword,
              onChanged: (v) =>
                  context.read<ChangePasswordBloc>().add(ConfirmPasswordChangedEvent(v)),
              onToggleVisibility: () =>
                  context.read<ChangePasswordBloc>().add(ToggleConfirmPasswordVisibilityEvent()),
            ),
          ],
        );
      },
    );
  }
}

class _PasswordInput extends StatelessWidget {
  final String hint;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onToggleVisibility;

  const _PasswordInput({
    required this.hint,
    required this.obscureText,
    this.onChanged,
    this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hint,
        prefixIcon: Icon(Icons.lock_outline, color: appTheme.black_900),
        suffixIcon: IconButton(
          onPressed: onToggleVisibility,
          icon: Icon(
            obscureText ? Icons.visibility : Icons.visibility_off,
            color: appTheme.black_900,
          ),
        ),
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
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16.fSize,
        color: appTheme.black_900,
      ),
    );
  }
}

class _ConfirmButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePasswordBloc, ChangePasswordState>(
      listener: (context, state) {
        // Handle navigation after successful password change if needed
      },
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            context.read<ChangePasswordBloc>().add(ConfirmButtonPressedEvent());
            NavigatorService.goBack();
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
            "Confirm",
            style: TextStyle(
              fontSize: 16.fSize,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}

