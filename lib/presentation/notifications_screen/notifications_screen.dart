import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/notifications_bloc.dart';
import 'bloc/notifications_state.dart';
import 'bloc/notifications_event.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<NotificationsBloc>(
      create: (context) => NotificationsBloc(NotificationsState())
        ..add(NotificationsInitialEvent()),
      child: const NotificationsScreen(),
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
                child: BlocBuilder<NotificationsBloc, NotificationsState>(
                  builder: (context, state) {
                    if (state.hasNotifications) {
                      return _NotificationsList();
                    } else {
                      return _EmptyState();
                    }
                  },
                ),
              ),
              BlocBuilder<NotificationsBloc, NotificationsState>(
                builder: (context, state) {
                  if (!state.hasNotifications) {
                    return Column(
                      children: [
                        _ExploreButton(),
                        SizedBox(height: 24.h),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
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
                "Notifications",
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

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _BellIllustration(),
          SizedBox(height: 32.h),
          Text(
            "No Notification yet",
            style: TextStyle(
              fontSize: 24.fSize,
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
              color: appTheme.black_900,
            ),
          ),
        ],
      ),
    );
  }
}

class _BellIllustration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Ringing motion lines
        Positioned(
          left: 40.h,
          child: Transform.rotate(
            angle: -0.3,
            child: Container(
              width: 4.h,
              height: 80.h,
              decoration: BoxDecoration(
                color: appTheme.black_900.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.h),
              ),
            ),
          ),
        ),
        Positioned(
          right: 40.h,
          child: Transform.rotate(
            angle: 0.3,
            child: Container(
              width: 4.h,
              height: 80.h,
              decoration: BoxDecoration(
                color: appTheme.black_900.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.h),
              ),
            ),
          ),
        ),
        // Bell icon
        Container(
          width: 120.h,
          height: 120.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Bell body (using icon with custom color)
              Container(
                width: 100.h,
                height: 100.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700), // Golden yellow
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appTheme.black_900,
                    width: 3,
                  ),
                ),
                child: Icon(
                  Icons.notifications,
                  size: 60.h,
                  color: appTheme.black_900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NotificationsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsBloc, NotificationsState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.h),
            child: Column(
              children: [
                SizedBox(height: 16.h),
                ...state.notifications.map((notification) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: _NotificationCard(notification: notification),
                    )),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationItem notification;

  const _NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0F0), // Light pink
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Icon(
                Icons.notifications_outlined,
                size: 32.h,
                color: appTheme.red_700,
              ),
              if (!notification.isRead)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 10.h,
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2196F3), // Blue
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 16.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontFamily: 'Inter',
                    color: appTheme.black_900,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  notification.message,
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontFamily: 'Inter',
                    color: appTheme.black_900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExploreButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            // Navigate to categories or home screen
            NavigatorService.pushNamed(AppRoutes.homeScreen);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8B4513), // Terracotta/reddish-brown
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.h),
            ),
            padding: EdgeInsets.symmetric(vertical: 16.h),
            elevation: 0,
          ),
          child: Text(
            "Explore Categories",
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

