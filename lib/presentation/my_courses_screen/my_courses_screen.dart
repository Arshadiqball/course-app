import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/my_courses_bloc.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<MyCoursesBloc>(
      create: (context) => MyCoursesBloc(MyCoursesState())
        ..add(MyCoursesInitialEvent()),
      child: const MyCoursesScreen(),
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
            SizedBox(height: 16.h),
            _SearchAndFilter(),
            SizedBox(height: 16.h),
            _TabBar(),
            Expanded(
              child: _CourseList(),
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
                "My Courses",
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

class _SearchAndFilter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCoursesBloc, MyCoursesState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) =>
                      context.read<MyCoursesBloc>().add(SearchChangedEvent(value)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Search courses...",
                    prefixIcon: Icon(Icons.search, color: appTheme.gray_800),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 14.h),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.h),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.h),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.h),
                      borderSide: BorderSide(color: appTheme.red_700, width: 1.5),
                    ),
                  ),
                  style: TextStyle(fontFamily: 'Inter', fontSize: 14.fSize),
                ),
              ),
              SizedBox(width: 12.h),
              Container(
                width: 48.h,
                height: 48.h,
                decoration: BoxDecoration(
                  color: appTheme.red_700,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.tune, color: Colors.white, size: 24.h),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TabBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCoursesBloc, MyCoursesState>(
      builder: (context, state) {
        final selectedTab = state.selectedTab ?? 'All Courses';
        final tabs = ['All Courses', 'In Progress', 'Completed'];

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h),
          child: Row(
            children: tabs.map((tab) {
              final isSelected = tab == selectedTab;
              return Expanded(
                child: GestureDetector(
                  onTap: () => context.read<MyCoursesBloc>().add(ChangeTabEvent(tab)),
                  child: Column(
                    children: [
                      Text(
                        tab,
                        style: TextStyle(
                          fontSize: 14.fSize,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          fontFamily: 'Inter',
                          color: isSelected ? appTheme.red_700 : appTheme.black_900,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      if (isSelected)
                        Container(
                          height: 2.h,
                          color: appTheme.red_700,
                        )
                      else
                        SizedBox(height: 2.h),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

class _CourseList extends StatelessWidget {
  final List<Map<String, dynamic>> _allCourses = [
    {
      'title': 'Leading MBBS Sp...',
      'instructor': 'Dr. Taimur Khalil',
      'progress': 45,
      'isCompleted': false,
      'image': 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=400&q=80',
    },
    {
      'title': 'Leading FCPS Sp...',
      'instructor': 'Dr Usman Sharif',
      'progress': 30,
      'isCompleted': false,
      'image': 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400&q=80',
    },
    {
      'title': 'Leading MBBS Sp...',
      'instructor': 'Dr. Taimur Khalil',
      'progress': 100,
      'isCompleted': true,
      'image': 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=400&q=80',
    },
    {
      'title': 'Leading FCPS Sp...',
      'instructor': 'Dr Usman Sharif',
      'progress': 30,
      'isCompleted': false,
      'image': 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCoursesBloc, MyCoursesState>(
      builder: (context, state) {
        final selectedTab = state.selectedTab ?? 'All Courses';
        final searchQuery = state.searchQuery ?? '';

        List<Map<String, dynamic>> filteredCourses = _allCourses.where((course) {
          // Filter by tab
          if (selectedTab == 'In Progress' && (course['isCompleted'] == true || course['progress'] == 100)) {
            return false;
          }
          if (selectedTab == 'Completed' && course['isCompleted'] != true) {
            return false;
          }

          // Filter by search query
          if (searchQuery.isNotEmpty) {
            final query = searchQuery.toLowerCase();
            return course['title'].toString().toLowerCase().contains(query) ||
                course['instructor'].toString().toLowerCase().contains(query);
          }

          return true;
        }).toList();

        if (filteredCourses.isEmpty) {
          return Center(
            child: Text(
              'No courses found',
              style: TextStyle(
                fontSize: 16.fSize,
                fontFamily: 'Inter',
                color: appTheme.gray_800,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 16.h),
          itemCount: filteredCourses.length,
          itemBuilder: (context, index) {
            final course = filteredCourses[index];
            return _CourseCard(
              title: course['title'],
              instructor: course['instructor'],
              progress: course['progress'],
              isCompleted: course['isCompleted'],
              imageUrl: course['image'],
            );
          },
        );
      },
    );
  }
}

class _CourseCard extends StatelessWidget {
  final String title;
  final String instructor;
  final int progress;
  final bool isCompleted;
  final String imageUrl;

  const _CourseCard({
    required this.title,
    required this.instructor,
    required this.progress,
    required this.isCompleted,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final buttonColor = isCompleted ? const Color(0xFF3949AB) : appTheme.red_700;
    final progressColor = isCompleted ? appTheme.red_700 : const Color(0xFF3949AB);

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.h),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 100.h,
            height: 100.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.h),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.fSize,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                    color: appTheme.black_900,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6.h),
                Text(
                  instructor,
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                    color: appTheme.gray_800,
                  ),
                ),
                SizedBox(height: 12.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => NavigatorService.pushNamed(AppRoutes.courseLecturesScreen),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.h),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      elevation: 0,
                    ),
                    child: Text(
                      isCompleted ? "Completed" : "Continue",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.h),
          _CircularProgress(
            progress: progress,
            color: progressColor,
          ),
        ],
      ),
    );
  }
}

class _CircularProgress extends StatelessWidget {
  final int progress;
  final Color color;

  const _CircularProgress({
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60.h,
      height: 60.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 60.h,
            height: 60.h,
            child: CircularProgressIndicator(
              value: progress / 100,
              strokeWidth: 6,
              backgroundColor: appTheme.grey200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Text(
            "$progress%",
            style: TextStyle(
              fontSize: 12.fSize,
              fontWeight: FontWeight.w700,
              fontFamily: 'Inter',
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

