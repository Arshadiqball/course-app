import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import 'bloc/signup_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<SignUpBloc>(
      create: (context) => SignUpBloc(SignUpState(
        obscurePassword: true,
        obscureConfirm: true,
      ))..add(SignUpInitialEvent()),
      child: const SignUpScreen(),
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
                            "Get Started",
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
                            "It is a long established fact that a\nreader will be distracted",
                            style: TextStyle(
                              fontSize: 14.fSize,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: appTheme.gray_800,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: 22.h),
                        _SignUpForm(),
                        const SizedBox(height: 24),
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

class _SignUpForm extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  _SignUpForm();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(builder: (context, state) {
      return Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _RoundedInput(
              hint: "Enter Email / Phone Number",
              prefix: Icons.mail_outline,
              onChanged: (v) => context.read<SignUpBloc>().add(EmailChangedEvent(v)),
            ),
            SizedBox(height: 14.h),
            _RoundedInput(
              hint: "Password",
              prefix: Icons.lock_outline,
              obscureText: state.obscurePassword ?? true,
              suffix: IconButton(
                onPressed: () => context
                    .read<SignUpBloc>()
                    .add(TogglePasswordVisibilityEvent()),
                icon: Icon(
                  (state.obscurePassword ?? true)
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
              ),
              onChanged: (v) =>
                  context.read<SignUpBloc>().add(PasswordChangedEvent(v)),
            ),
            SizedBox(height: 14.h),
            _RoundedInput(
              hint: "Confirm Password",
              prefix: Icons.lock_outline,
              obscureText: state.obscureConfirm ?? true,
              suffix: IconButton(
                onPressed: () => context
                    .read<SignUpBloc>()
                    .add(ToggleConfirmVisibilityEvent()),
                icon: Icon(
                  (state.obscureConfirm ?? true)
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
              ),
              onChanged: (v) =>
                  context.read<SignUpBloc>().add(ConfirmChangedEvent(v)),
            ),
            SizedBox(height: 18.h),
            _PrimaryActionButton(text: "Sign Up", onTap: () {}),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(child: Divider(color: appTheme.grey200, thickness: 1)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.h),
                  child: Text('or',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 14.fSize)),
                ),
                Expanded(child: Divider(color: appTheme.grey200, thickness: 1)),
              ],
            ),
            SizedBox(height: 18.h),
            _OutlinedAuthButton(
              icon: const Icon(Icons.g_mobiledata, size: 28, color: Colors.black87),
              label: "Log in with Google",
              onPressed: () {},
            ),
            SizedBox(height: 12.h),
            _OutlinedAuthButton(
              icon: const Icon(Icons.apple, size: 22, color: Colors.black87),
              label: "Log in with Apple",
              onPressed: () {},
            ),
          ],
        ),
      );
    });
  }
}

class _RoundedInput extends StatelessWidget {
  final String hint;
  final IconData prefix;
  final Widget? suffix;
  final bool obscureText;
  final ValueChanged<String>? onChanged;

  const _RoundedInput({
    required this.hint,
    required this.prefix,
    this.suffix,
    this.obscureText = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: appTheme.white_A700,
        hintText: hint,
        prefixIcon: Icon(prefix),
        suffixIcon: suffix,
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

class _PrimaryActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _PrimaryActionButton({required this.text, required this.onTap});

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
          text,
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

class _OutlinedAuthButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback onPressed;

  const _OutlinedAuthButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: Text(
          label,
          style: TextStyle(fontFamily: 'Inter', fontSize: 16.fSize),
        ),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black87,
        backgroundColor: Colors.white,
        side: BorderSide(color: appTheme.black_900.withOpacity(0.12)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.h)),
      ),
    );
  }
}


