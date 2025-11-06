import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/my_favorites_bloc.dart';
import 'bloc/my_favorites_state.dart';
import 'bloc/my_favorites_event.dart';

class MyFavoritesScreen extends StatelessWidget {
  const MyFavoritesScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<MyFavoritesBloc>(
      create: (context) => MyFavoritesBloc(MyFavoritesState())
        ..add(MyFavoritesInitialEvent()),
      child: const MyFavoritesScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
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
                      SizedBox(height: 16.h),
                      _TopCourseCards(),
                      SizedBox(height: 16.h),
                      _FreeDemoBanner(),
                      SizedBox(height: 16.h),
                      _BottomCourseCards(),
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
    return BlocBuilder<MyFavoritesBloc, MyFavoritesState>(
      builder: (context, state) {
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
                    "My Favorites (${state.favoriteCount})",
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
      },
    );
  }
}

class _TopCourseCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _CourseCard(isMBBS: true)),
        SizedBox(width: 12.h),
        Expanded(child: _CourseCard(isMBBS: false)),
      ],
    );
  }
}

class _BottomCourseCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _CourseCard(isMBBS: true)),
        SizedBox(width: 12.h),
        Expanded(child: _CourseCard(isMBBS: true)),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  final bool isMBBS;

  const _CourseCard({required this.isMBBS});

  @override
  Widget build(BuildContext context) {
    final isActive = !isMBBS;
    final bgColor = isActive ? appTheme.red_700 : const Color(0xFFFFF0F0);
    final textColor = isActive ? Colors.white : appTheme.black_900;

    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isMBBS ? "MBBS" : "FCPS",
                style: TextStyle(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: textColor,
                ),
              ),
              Text(
                isMBBS ? "7000Rs" : "6500Rs",
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                  color: textColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          if (isMBBS)
            Text(
              "Coming Soon",
              style: TextStyle(
                fontSize: 12.fSize,
                fontFamily: 'Inter',
                color: textColor,
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BulletItem("Courses", textColor),
                _BulletItem("Mock Tests", textColor),
                _BulletItem("Live Classes", textColor),
                _BulletItem("Video Lectures", textColor),
              ],
            ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.verified, size: 16.h, color: textColor),
                  SizedBox(width: 4.h),
                  Text(
                    "Certificate",
                    style: TextStyle(
                      fontSize: 12.fSize,
                      fontFamily: 'Inter',
                      color: textColor,
                    ),
                  ),
                ],
              ),
              Text(
                "6h 45m",
                style: TextStyle(
                  fontSize: 12.fSize,
                  fontFamily: 'Inter',
                  color: textColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  final String text;
  final Color color;
  const _BulletItem(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          Text(
            "• ",
            style: TextStyle(fontSize: 12.fSize, color: color),
          ),
          Text(
            text,
            style: TextStyle(
              fontSize: 12.fSize,
              fontFamily: 'Inter',
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _FreeDemoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.h),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A237E),
            const Color(0xFF3949AB),
            Colors.black87,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 20.h,
            left: 16.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Free Demo Class...",
                  style: TextStyle(
                    fontSize: 20.fSize,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "by Dr Sehrish Liaqat",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontFamily: 'Inter',
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 60.h,
            left: 16.h,
            child: Row(
              children: [
                SizedBox(
                  width: (32.h * 4) - (8.h * 3),
                  height: 32.h,
                  child: Stack(
                    children: List.generate(4, (index) {
                      final double spacing = 8.h; // visible overlap
                      final double avatarSize = 32.h;
                      final double offset = index * (avatarSize - spacing);
                      return Positioned(
                        left: offset < 0 ? 0 : offset, // prevent negative offset
                        child: Container(
                          width: avatarSize,
                          height: avatarSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            color: Colors.blue,
                          ),
                          child: Icon(Icons.person, size: 18.h, color: Colors.white),
                        ),
                      );
                    }),
                  ),
                ),
                SizedBox(width: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.h),
                  ),
                  child: Text(
                    "+3k",
                    style: TextStyle(
                      fontSize: 12.fSize,
                      fontFamily: 'Inter',
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20.h,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  NavigatorService.pushNamed(AppRoutes.courseBuyScreen);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: appTheme.red_700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.h),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 32.h, vertical: 12.h),
                  elevation: 0,
                ),
                child: Text(
                  "See Details",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

