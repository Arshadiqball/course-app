import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/course_lectures_bloc.dart';

class CourseLecturesScreen extends StatelessWidget {
  const CourseLecturesScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<CourseLecturesBloc>(
      create: (context) => CourseLecturesBloc(CourseLecturesState())
        ..add(CourseLecturesInitialEvent()),
      child: const CourseLecturesScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            _VideoPlayer(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _CourseInfo(),
                    _CoursePlaylist(),
                    SizedBox(height: 80.h),
                  ],
                ),
              ),
            ),
            _BottomActionBar(),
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
          Expanded(
            child: Center(
              child: Text(
                "Leading FCPS Specialists",
                style: TextStyle(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Container(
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
            child: Icon(Icons.more_vert, size: 24.h, color: appTheme.black_900),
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
        borderRadius: BorderRadius.circular(16.h),
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 80.h,
              height: 80.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow,
                size: 50.h,
                color: appTheme.red_700,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 10.h),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.h),
                  bottomRight: Radius.circular(16.h),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.play_arrow, color: Colors.white, size: 20.h),
                  SizedBox(width: 8.h),
                  Text(
                    "02:00",
                    style: TextStyle(
                      fontSize: 12.fSize,
                      fontFamily: 'Inter',
                      color: Colors.white,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 4.h,
                      margin: EdgeInsets.symmetric(horizontal: 8.h),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(2.h),
                      ),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final progressWidth = constraints.maxWidth * 0.35;
                          return Stack(
                            children: [
                              FractionallySizedBox(
                                widthFactor: 0.35,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: appTheme.red_700,
                                    borderRadius: BorderRadius.circular(2.h),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: progressWidth - 6.h,
                                child: Container(
                                  width: 12.h,
                                  height: 12.h,
                                  decoration: BoxDecoration(
                                    color: appTheme.red_700,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 2),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                  Text(
                    "03:32:00",
                    style: TextStyle(
                      fontSize: 12.fSize,
                      fontFamily: 'Inter',
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8.h),
                  Icon(Icons.fullscreen, color: Colors.white, size: 20.h),
                  SizedBox(width: 4.h),
                  Icon(Icons.open_in_full, color: Colors.white, size: 18.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseLecturesBloc, CourseLecturesState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(18.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Leading FCPS Specialists – Pakistan & Global Services",
                style: TextStyle(
                  fontSize: 20.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Advance Your Medical Career with Trusted Courses & Quizzes – Pakistan & Worldwide",
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  color: appTheme.gray_800,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 16.h),
              Divider(color: appTheme.grey200, thickness: 1),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(Icons.access_time, size: 20.h, color: appTheme.gray_800),
                  SizedBox(width: 8.h),
                  Text(
                    "3 hrs 32mn",
                    style: TextStyle(
                      fontSize: 14.fSize,
                      fontFamily: 'Inter',
                      color: appTheme.gray_800,
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => context.read<CourseLecturesBloc>().add(ToggleMarkCompleteEvent()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appTheme.red_100,
                      foregroundColor: appTheme.red_700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.h),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.h),
                      elevation: 0,
                    ),
                    child: Text(
                      state.isMarkedComplete == true ? "Marked Complete" : "Mark As Complete",
                      style: TextStyle(
                        fontSize: 12.fSize,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CoursePlaylist extends StatelessWidget {
  final List<Map<String, dynamic>> _lessons = [
    {
      'title': 'Leading FCPS Specialists - Pakistan and ...',
      'duration': '3 hrs 32mn',
      'isActive': true,
    },
    {
      'title': 'Extensive Clinical Pediatrics Course by..',
      'duration': '1 hrs 58mn',
      'isActive': false,
    },
    {
      'title': 'Crash Course Pediatrics - 2.5 Month Sess...',
      'duration': '2 hrs 15mn',
      'isActive': false,
    },
    {
      'title': 'Advanced Cardiology Techniques',
      'duration': '1 hrs 45mn',
      'isActive': false,
    },
    {
      'title': 'Surgical Procedures Overview',
      'duration': '2 hrs 30mn',
      'isActive': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseLecturesBloc, CourseLecturesState>(
      builder: (context, state) {
        final selectedIndex = state.selectedLessonIndex ?? 0;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Course Playlist",
                    style: TextStyle(
                      fontSize: 18.fSize,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: appTheme.black_900,
                    ),
                  ),
                  SizedBox(width: 8.h),
                  Icon(Icons.book_outlined, size: 18.h, color: appTheme.gray_800),
                  SizedBox(width: 4.h),
                  Text(
                    "22 Lesson",
                    style: TextStyle(
                      fontSize: 14.fSize,
                      fontFamily: 'Inter',
                      color: appTheme.gray_800,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              ...List.generate(_lessons.length, (index) {
                final lesson = _lessons[index];
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () => context.read<CourseLecturesBloc>().add(SelectLessonEvent(index)),
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(16.h),
                    decoration: BoxDecoration(
                      color: isSelected ? appTheme.red_100 : Colors.white,
                      borderRadius: BorderRadius.circular(12.h),
                      border: Border.all(
                        color: isSelected ? appTheme.red_700 : appTheme.grey200,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40.h,
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: isSelected ? appTheme.red_700 : appTheme.grey200,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isSelected ? Icons.play_arrow : Icons.circle,
                            color: isSelected ? Colors.white : appTheme.gray_800,
                            size: isSelected ? 24.h : 20.h,
                          ),
                        ),
                        SizedBox(width: 16.h),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lesson['title'],
                                style: TextStyle(
                                  fontSize: 15.fSize,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                  color: appTheme.black_900,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 6.h),
                              Row(
                                children: [
                                  Icon(Icons.access_time, size: 14.h, color: appTheme.gray_800),
                                  SizedBox(width: 4.h),
                                  Text(
                                    lesson['duration'],
                                    style: TextStyle(
                                      fontSize: 12.fSize,
                                      fontFamily: 'Inter',
                                      color: appTheme.gray_800,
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
              }),
            ],
          ),
        );
      },
    );
  }
}

class _BottomActionBar extends StatelessWidget {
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
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: appTheme.red_700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.h),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  elevation: 0,
                ),
                child: Text(
                  "Discussion",
                  style: TextStyle(
                    fontSize: 16.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.h),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3949AB),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.h),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  elevation: 0,
                ),
                child: Text(
                  "Comments",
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
      ),
    );
  }
}

