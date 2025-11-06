import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/home_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) => HomeBloc(HomeState())..add(HomeInitialEvent()),
      child: const HomeScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TopBar(),
                    SizedBox(height: 16.h),
                    _FeaturedBanner(),
                    SizedBox(height: 24.h),
                    _ChooseCategorySection(),
                    SizedBox(height: 24.h),
                    _FeaturedCoursesSection(),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
            _BottomNavigationBar(),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 50.h,
            height: 50.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: appTheme.grey200,
            ),
            child: Icon(Icons.person, size: 30.h, color: appTheme.gray_800),
          ),
          const Spacer(),
          Container(
            width: 40.h,
            height: 40.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Icon(Icons.search, size: 24.h, color: appTheme.black_900),
          ),
          SizedBox(width: 12.h),
          GestureDetector(
            onTap: () {
              NavigatorService.pushNamed(AppRoutes.notificationsScreen);
            },
            child: Stack(
              children: [
                Container(
                  width: 40.h,
                  height: 40.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Icon(Icons.notifications_outlined,
                      size: 24.h, color: appTheme.black_900),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 8.h,
                    height: 8.h,
                    decoration: BoxDecoration(
                      color: appTheme.red_700,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.h),
          GestureDetector(
            onTap: () {
              NavigatorService.pushNamed(AppRoutes.checkoutScreen);
            },
            child: Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Icon(Icons.shopping_cart_outlined,
                  size: 24.h, color: appTheme.black_900),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        NavigatorService.pushNamed(AppRoutes.courseLecturesScreen);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 18.h),
        padding: EdgeInsets.all(20.h),
        decoration: BoxDecoration(
          color: const Color(0xFF1A237E),
          borderRadius: BorderRadius.circular(20.h),
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _StatItem("25+ Lecture", Colors.white70),
              _StatItem("45 Enrolled", Colors.white70),
              _StatItem("4.8 Rating", Colors.white70),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  "Leading MBBS Specialists",
                  style: TextStyle(
                    fontSize: 24.fSize,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF3949AB),
                  borderRadius: BorderRadius.circular(20.h),
                  border: Border.all(color: Colors.white70, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "30",
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 4.h),
                    Text(
                      "Seat Available",
                      style: TextStyle(
                        fontSize: 12.fSize,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Container(
                width: 40.h,
                height: 40.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Icon(Icons.person, size: 24.h, color: appTheme.gray_800),
              ),
              SizedBox(width: 12.h),
              Text(
                "Dr Usman Sharif",
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontFamily: 'Inter',
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: appTheme.red_700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.h),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 12.h),
                ),
                child: Text(
                  "Buy Now",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String text;
  final Color color;
  const _StatItem(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12.fSize,
        fontFamily: 'Inter',
        color: color,
      ),
    );
  }
}

class _ChooseCategorySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Choose Category",
                style: TextStyle(
                  fontSize: 20.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "See More",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontFamily: 'Inter',
                    color: appTheme.red_700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: Row(
            children: [
              Expanded(child: _CategoryCard(isMBBS: true)),
              SizedBox(width: 12.h),
              Expanded(child: _CategoryCard(isMBBS: false)),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final bool isMBBS;
  const _CategoryCard({required this.isMBBS});

  @override
  Widget build(BuildContext context) {
    final isActive = !isMBBS;
    final bgColor = isActive ? appTheme.red_700 : Colors.white;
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
          Text("• ", style: TextStyle(color: color, fontSize: 12.fSize)),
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

class _FeaturedCoursesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Featured Courses",
                style: TextStyle(
                  fontSize: 20.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "See More",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontFamily: 'Inter',
                    color: appTheme.red_700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: _FeaturedCourseCard(),
        ),
      ],
    );
  }
}

class _FeaturedCourseCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.h),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3949AB).withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.h),
        child: Stack(
          children: [
            // Background image with strong red filter
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1551601651-2a8555f1a136?w=800&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: appTheme.red_700.withOpacity(0.85),
                ),
              ),
            ),
            // Content
            Padding(
              padding: EdgeInsets.all(20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Free Demo Class...",
                        style: TextStyle(
                          fontSize: 24.fSize,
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
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: (36.h * 5) - (10.h * 4),
                            height: 36.h,
                            child: Stack(
                              children: List.generate(5, (index) {
                                final colors = [
                                  Colors.orange,
                                  Colors.green,
                                  Colors.brown,
                                  Colors.blue,
                                  Colors.purple,
                                ];
                                return Positioned(
                                  left: (index * (36.h - 10.h)),
                                  child: Container(
                                    width: 36.h,
                                    height: 36.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 2.5),
                                      color: colors[index % colors.length],
                                    ),
                                    child: Icon(Icons.person, size: 18.h, color: Colors.white),
                                  ),
                                );
                              }),
                            ),
                          ),
                          SizedBox(width: 8.h),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(14.h),
                            ),
                            child: Text(
                              "+3k",
                              style: TextStyle(
                                fontSize: 13.fSize,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Inter',
                                color: appTheme.black_900,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => NavigatorService.pushNamed(AppRoutes.courseBuyScreen),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: appTheme.red_700,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.h),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            elevation: 0,
                          ),
                          child: Text(
                            "See Details",
                            style: TextStyle(
                              fontSize: 15.fSize,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavigationBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.h, vertical: 0),
      decoration: BoxDecoration(
        color: appTheme.red_700,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.h),
          topRight: Radius.circular(25.h),
          bottomLeft: Radius.circular(25.h),
          bottomRight: Radius.circular(25.h),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.home_outlined, label: "Home", isActive: true, route: null),
          _NavItem(icon: Icons.book_outlined, label: "Course", isActive: false, route: AppRoutes.myCoursesScreen),
          _NavItem(icon: Icons.psychology_outlined, label: "Quiz Bank", isActive: false, route: AppRoutes.quizBankScreen),
          _NavItem(icon: Icons.person_outline, label: "Profile", isActive: false, route: AppRoutes.profileScreen),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final String? route;
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    this.route,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: route != null ? () => NavigatorService.pushNamed(route!) : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 26.h,
              ),
              if (isActive)
                Positioned(
                  bottom: -6,
                  child: Container(
                    width: 8.h,
                    height: 8.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3949AB),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3949AB).withOpacity(0.5),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.fSize,
              fontFamily: 'Inter',
              color: Colors.white,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

