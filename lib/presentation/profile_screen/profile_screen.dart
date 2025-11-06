import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/profile_bloc.dart';
import 'bloc/profile_state.dart';
import 'bloc/profile_event.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<ProfileBloc>(
      create: (context) => ProfileBloc(ProfileState())..add(ProfileInitialEvent()),
      child: const ProfileScreen(),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 24.h),
                      _UserProfileSection(),
                      SizedBox(height: 24.h),
                      _SettingsSection(),
                      SizedBox(height: 16.h),
                      _AddonsSection(),
                      SizedBox(height: 16.h),
                      _SupportSection(),
                      SizedBox(height: 24.h),
                    ],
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
          GestureDetector(
            onTap: () {
              NavigatorService.pushNamed(AppRoutes.profileMainScreen);
            },
            child: Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                color: appTheme.grey200,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.edit, size: 20.h, color: appTheme.red_700),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserProfileSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80.h,
                height: 80.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFB2DFDB),
                ),
                child: ClipOval(
                  child: Container(
                    color: const Color(0xFFB2DFDB),
                    child: Icon(Icons.person, size: 50.h, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(width: 16.h),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mohsin Ahmed",
                      style: TextStyle(
                        fontSize: 24.fSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: appTheme.black_900,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "mohsin.ahmed@example.com",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        fontFamily: 'Inter',
                        color: appTheme.gray_800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "Student",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        fontFamily: 'Inter',
                        color: const Color(0xFF2196F3),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                NavigatorService.pushNamed(AppRoutes.profileMainScreen);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: appTheme.red_700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.h),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                elevation: 0,
              ),
              child: Text(
                "Edit Profile",
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.h),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(20.h),
              child: Text(
                "Settings",
                style: TextStyle(
                  fontSize: 20.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
            ),
            _SettingsItem(
              icon: Icons.lock_outline,
              title: "Account Settings",
              onTap: () {},
            ),
            Divider(height: 1, color: appTheme.grey200),
            _SettingsItem(
              icon: Icons.receipt_long_outlined,
              title: "Purchase History",
              onTap: () {},
            ),
            Divider(height: 1, color: appTheme.grey200),
            _SettingsItem(
              icon: Icons.workspace_premium_outlined,
              title: "Certificates / Achievements",
              onTap: () {},
            ),
            Divider(height: 1, color: appTheme.grey200),
            _SettingsItem(
              icon: Icons.favorite_outline,
              title: "My Favorites",
              onTap: () {
                NavigatorService.pushNamed(AppRoutes.myFavoritesScreen);
              },
            ),
            Divider(height: 1, color: appTheme.grey200),
            _SettingsItem(
              icon: Icons.leaderboard_outlined,
              title: "Scoreboard",
              onTap: () {
                NavigatorService.pushNamed(AppRoutes.scoreboardScreen);
              },
            ),
            Divider(height: 1, color: appTheme.grey200),
            _SettingsItem(
              icon: Icons.quiz_outlined,
              title: "Create Custom Quiz",
              onTap: () {
                NavigatorService.pushNamed(AppRoutes.createCustomQuizScreen);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AddonsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.h),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(20.h),
              child: Text(
                "Add-ons",
                style: TextStyle(
                  fontSize: 20.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
            ),
            BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                return _AddonsItem(
                  icon: Icons.brightness_6_outlined,
                  title: "Dark / Light Mode",
                  isToggle: true,
                  toggleValue: state.isDarkMode,
                  onToggle: (value) {
                    context.read<ProfileBloc>().add(ToggleDarkModeEvent(value));
                  },
                );
              },
            ),
            Divider(height: 1, color: appTheme.grey200),
            _AddonsItem(
              icon: Icons.language_outlined,
              title: "Language Settings",
              isToggle: false,
              onTap: () {},
            ),
            Divider(height: 1, color: appTheme.grey200),
            _AddonsItem(
              icon: Icons.people_outline,
              title: "Referral / Invite Friends",
              isToggle: false,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.h),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(20.h),
              child: Text(
                "Support",
                style: TextStyle(
                  fontSize: 20.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
            ),
            _SettingsItem(
              icon: Icons.phone_outlined,
              title: "Contact Support",
              onTap: () {
                NavigatorService.pushNamed(AppRoutes.contactUsScreen);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 16.h),
        child: Row(
          children: [
            Icon(icon, size: 24.h, color: appTheme.black_900),
            SizedBox(width: 16.h),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontFamily: 'Inter',
                  color: appTheme.black_900,
                ),
              ),
            ),
            Icon(Icons.chevron_right, size: 24.h, color: appTheme.gray_800),
          ],
        ),
      ),
    );
  }
}

class _AddonsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isToggle;
  final bool? toggleValue;
  final Function(bool)? onToggle;
  final VoidCallback? onTap;

  const _AddonsItem({
    required this.icon,
    required this.title,
    this.isToggle = false,
    this.toggleValue,
    this.onToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 16.h),
        child: Row(
          children: [
            Icon(icon, size: 24.h, color: appTheme.black_900),
            SizedBox(width: 16.h),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontFamily: 'Inter',
                  color: appTheme.black_900,
                ),
              ),
            ),
            if (isToggle && toggleValue != null && onToggle != null)
              Switch(
                value: toggleValue!,
                onChanged: onToggle,
                activeColor: Colors.green,
              )
            else if (!isToggle)
              Icon(Icons.chevron_right, size: 24.h, color: appTheme.gray_800),
          ],
        ),
      ),
    );
  }
}


