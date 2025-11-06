import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/course_buy_bloc.dart';

class CourseBuyScreen extends StatelessWidget {
  const CourseBuyScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<CourseBuyBloc>(
      create: (context) => CourseBuyBloc(CourseBuyState(isBookmarked: false))
        ..add(CourseBuyInitialEvent()),
      child: const CourseBuyScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Header(),
                    SizedBox(height: 16.h),
                    _VideoPlayer(),
                    SizedBox(height: 20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Free Demo Class- OMFS Extensive Clinical Course",
                            style: TextStyle(
                              fontSize: 22.fSize,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: appTheme.black_900,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          _InstructorSection(),
                          SizedBox(height: 24.h),
                          Text(
                            "Description",
                            style: TextStyle(
                              fontSize: 18.fSize,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: appTheme.black_900,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "Here are the extracted details from the image:\n\n"
                            "Instructor Name: Dr. Sehrish Liaqat\n"
                            "Credentials: BDS, MCPS, FCPS, MFDS\n"
                            "Instructor Role: Consultant Maxillofacial Surgeon\n"
                            "Course Name: OMFS Extensive Clinical Course",
                            style: TextStyle(
                              fontSize: 14.fSize,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: appTheme.gray_800,
                              height: 1.6,
                            ),
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            "Course Highlights",
                            style: TextStyle(
                              fontSize: 18.fSize,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: appTheme.black_900,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          _HighlightItem("25+ Lecture"),
                          _HighlightItem("45 Enrolled"),
                          _HighlightItem("4.8 Rating"),
                          _HighlightItem("Certificate Included"),
                          SizedBox(height: 100.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _BuyNowButton(),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => NavigatorService.goBack(),
            child: Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(Icons.chevron_left, size: 24.h, color: appTheme.black_900),
            ),
          ),
          BlocBuilder<CourseBuyBloc, CourseBuyState>(
            builder: (context, state) {
              return GestureDetector(
                onTap: () => context.read<CourseBuyBloc>().add(ToggleBookmarkEvent()),
                child: Container(
                  width: 40.h,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    state.isBookmarked == true ? Icons.bookmark : Icons.bookmark_border,
                    size: 24.h,
                    color: appTheme.red_700,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _VideoPlayer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 18.h),
      height: 220.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.h),
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1551601651-2a8555f1a136?w=800&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 70.h,
              height: 70.h,
              decoration: BoxDecoration(
                color: const Color(0xFF3949AB),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3949AB).withOpacity(0.5),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(
                Icons.play_arrow,
                size: 40.h,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InstructorSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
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
        SizedBox(width: 12.h),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Dr Sehrish Liaqat",
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "Consultant Maxillofacial Surgeon",
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  color: appTheme.gray_800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HighlightItem extends StatelessWidget {
  final String text;
  const _HighlightItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 20.h, color: appTheme.red_700),
          SizedBox(width: 8.h),
          Text(
            text,
            style: TextStyle(
              fontSize: 14.fSize,
              fontFamily: 'Inter',
              color: appTheme.gray_800,
            ),
          ),
        ],
      ),
    );
  }
}

class _BuyNowButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 56.h,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: appTheme.red_700,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.h),
              ),
              elevation: 0,
            ),
            child: Text(
              "Buy Now",
              style: TextStyle(
                fontSize: 18.fSize,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

