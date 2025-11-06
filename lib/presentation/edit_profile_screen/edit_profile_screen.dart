import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/edit_profile_bloc.dart';
import 'bloc/edit_profile_state.dart';
import 'bloc/edit_profile_event.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<EditProfileBloc>(
      create: (context) => EditProfileBloc(EditProfileState())
        ..add(EditProfileInitialEvent()),
      child: const EditProfileScreen(),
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
                        SizedBox(height: 32.h),
                        _ProfilePictureSection(),
                        SizedBox(height: 40.h),
                        _FormFields(),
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
                "Profile",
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

class _ProfilePictureSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 120.h,
            height: 120.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFB2DFDB),
            ),
            child: ClipOval(
              child: Container(
                color: const Color(0xFFB2DFDB),
                child: Icon(Icons.person, size: 70.h, color: Colors.white),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: GestureDetector(
              onTap: () {
                // Handle profile picture edit
              },
              child: Container(
                width: 36.h,
                height: 36.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF2196F3),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: Icon(Icons.edit, size: 18.h, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FormFields extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProfileBloc, EditProfileState>(
      builder: (context, state) {
        return Column(
          children: [
            _RoundedInput(
              hint: "Name",
              value: state.name,
              onChanged: (v) =>
                  context.read<EditProfileBloc>().add(NameChangedEvent(v)),
            ),
            SizedBox(height: 16.h),
            _RoundedInput(
              hint: "Email",
              value: state.email,
              onChanged: (v) =>
                  context.read<EditProfileBloc>().add(EmailChangedEvent(v)),
            ),
            SizedBox(height: 16.h),
            _RoundedInput(
              hint: "Password",
              value: state.password,
              obscureText: state.obscurePassword,
              suffix: IconButton(
                onPressed: () => context
                    .read<EditProfileBloc>()
                    .add(TogglePasswordVisibilityEvent()),
                icon: Icon(
                  state.obscurePassword
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: appTheme.gray_800,
                ),
              ),
              onChanged: (v) =>
                  context.read<EditProfileBloc>().add(PasswordChangedEvent(v)),
            ),
          ],
        );
      },
    );
  }
}

class _RoundedInput extends StatelessWidget {
  final String hint;
  final String value;
  final bool obscureText;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;

  const _RoundedInput({
    required this.hint,
    required this.value,
    this.obscureText = false,
    this.suffix,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: value,
      onChanged: onChanged,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hint,
        contentPadding:
            EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide:
              BorderSide(color: appTheme.black_900.withOpacity(0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide:
              BorderSide(color: appTheme.black_900.withOpacity(0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.red_700, width: 1.5),
        ),
        suffixIcon: suffix,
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
    return BlocListener<EditProfileBloc, EditProfileState>(
      listener: (context, state) {
        // Handle navigation after successful update if needed
      },
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            context.read<EditProfileBloc>().add(ConfirmButtonPressedEvent());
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

