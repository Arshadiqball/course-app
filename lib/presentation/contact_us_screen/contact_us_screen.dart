import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/contact_us_bloc.dart';
import 'bloc/contact_us_state.dart';
import 'bloc/contact_us_event.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<ContactUsBloc>(
      create: (context) => ContactUsBloc(ContactUsState())
        ..add(ContactUsInitialEvent()),
      child: const ContactUsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F0),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18.h),
                  child: Column(
                    children: [
                      SizedBox(height: 24.h),
                      _InfoText(),
                      SizedBox(height: 24.h),
                      _ContactCards(),
                      SizedBox(height: 32.h),
                      _SocialMediaSection(),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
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
                "Contact Us",
                style: TextStyle(
                  fontSize: 24.fSize,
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

class _InfoText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text(
      "We're here to help! Get in touch with us\nthrough any of the following ways.",
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 16.fSize,
        fontFamily: 'Inter',
        color: appTheme.gray_800,
      ),
    );
  }
}

class _ContactCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ContactCard(
            icon: Icons.phone_outlined,
            title: "Call us",
            description: "Our team is on the line",
            availability: "Mon-Fri • 9-17",
            onTap: () {
              context.read<ContactUsBloc>().add(CallUsEvent());
              // You can implement actual calling functionality here
            },
          ),
        ),
        SizedBox(width: 16.h),
        Expanded(
          child: _ContactCard(
            icon: Icons.email_outlined,
            title: "Email us",
            description: "Our team is online",
            availability: "Mon-Fri • 9-17",
            onTap: () {
              context.read<ContactUsBloc>().add(EmailUsEvent());
              // You can implement email functionality here
            },
          ),
        ),
      ],
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String availability;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.availability,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFFE5E5),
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
          children: [
            Container(
              width: 60.h,
              height: 60.h,
              decoration: BoxDecoration(
                color: appTheme.red_700,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 30.h, color: Colors.white),
            ),
            SizedBox(height: 16.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 20.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.fSize,
                fontFamily: 'Inter',
                color: appTheme.gray_800,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              availability,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.fSize,
                fontFamily: 'Inter',
                color: appTheme.gray_800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialMediaSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactUsBloc, ContactUsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Contact us in Social Media",
              style: TextStyle(
                fontSize: 20.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 16.h),
            ...state.socialMediaItems.map((item) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: _SocialMediaItem(item: item),
                )),
          ],
        );
      },
    );
  }
}

class _SocialMediaItem extends StatelessWidget {
  final SocialMediaItem item;

  const _SocialMediaItem({required this.item});

  IconData _getIcon(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'instagram':
        return Icons.camera_alt_outlined;
      case 'telegram':
        return Icons.send_outlined;
      case 'facebook':
        return Icons.facebook_outlined;
      case 'whatsapp':
        return Icons.chat_bubble_outline;
      default:
        return Icons.link;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5E5),
        borderRadius: BorderRadius.circular(16.h),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50.h,
            height: 50.h,
            decoration: BoxDecoration(
              color: appTheme.red_700,
              shape: BoxShape.circle,
            ),
            child: Icon(_getIcon(item.icon), size: 24.h, color: Colors.white),
          ),
          SizedBox(width: 16.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 18.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: appTheme.black_900,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  item.details,
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontFamily: 'Inter',
                    color: appTheme.gray_800,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              context.read<ContactUsBloc>().add(OpenSocialMediaEvent(item.id));
              // You can implement actual social media link opening here
            },
            child: Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.upload_outlined, size: 20.h, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

