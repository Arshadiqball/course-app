import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/quiz_bank_bloc.dart';
import 'bloc/quiz_bank_state.dart';
import 'bloc/quiz_bank_event.dart';

class QuizBankScreen extends StatelessWidget {
  const QuizBankScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<QuizBankBloc>(
      create: (context) => QuizBankBloc(QuizBankState())
        ..add(QuizBankInitialEvent()),
      child: const QuizBankScreen(),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 24.h),
                      _MockQuizzesSection(),
                      SizedBox(height: 32.h),
                      _CustomQuizzesSection(),
                      SizedBox(height: 32.h),
                      _ScoreboardSection(),
                      SizedBox(height: 100.h), // Space for FAB
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _FloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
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
              ),
              child: Icon(Icons.chevron_left, size: 24.h, color: appTheme.black_900),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "Quiz Bank",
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

class _MockQuizzesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizBankBloc, QuizBankState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Mock Quizzes",
              style: TextStyle(
                fontSize: 22.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 200.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: state.mockQuizzes.length,
                itemBuilder: (context, index) {
                  return _MockQuizCard(quiz: state.mockQuizzes[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MockQuizCard extends StatelessWidget {
  final QuizItem quiz;

  const _MockQuizCard({required this.quiz});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280.h,
      margin: EdgeInsets.only(right: 16.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5E5),
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quiz.title,
                      style: TextStyle(
                        fontSize: 24.fSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: appTheme.black_900,
                      ),
                    ),
                    if (quiz.subtitle != null) ...[
                      SizedBox(height: 4.h),
                      Text(
                        quiz.subtitle!,
                        style: TextStyle(
                          fontSize: 14.fSize,
                          fontFamily: 'Inter',
                          color: appTheme.gray_800,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (quiz.difficulty.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3),
                    borderRadius: BorderRadius.circular(12.h),
                  ),
                  child: Text(
                    quiz.difficulty,
                    style: TextStyle(
                      fontSize: 12.fSize,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            "${quiz.questionCount} Question",
            style: TextStyle(
              fontSize: 16.fSize,
              fontFamily: 'Inter',
              color: appTheme.black_900,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                NavigatorService.pushNamed(
                  AppRoutes.startQuizScreen,
                  arguments: {
                    'quizTitle': quiz.title,
                    'quizType': 'Mock Quizzes',
                    'totalQuestions': quiz.questionCount,
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: appTheme.red_700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.h),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                elevation: 0,
              ),
              child: Text(
                "Start Quiz",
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

class _CustomQuizzesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizBankBloc, QuizBankState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Custom Quizzes",
              style: TextStyle(
                fontSize: 22.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 200.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: state.customQuizzes.length,
                itemBuilder: (context, index) {
                  return _CustomQuizCard(quiz: state.customQuizzes[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CustomQuizCard extends StatelessWidget {
  final QuizItem quiz;

  const _CustomQuizCard({required this.quiz});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280.h,
      margin: EdgeInsets.only(right: 16.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5E5),
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quiz.title,
            style: TextStyle(
              fontSize: 24.fSize,
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
              color: appTheme.black_900,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            "${quiz.questionCount} Question",
            style: TextStyle(
              fontSize: 16.fSize,
              fontFamily: 'Inter',
              color: appTheme.black_900,
            ),
          ),
          if (quiz.lastAttempt != null) ...[
            SizedBox(height: 8.h),
            Text(
              "Last Attempt: ${quiz.lastAttempt}",
              style: TextStyle(
                fontSize: 14.fSize,
                fontFamily: 'Inter',
                color: appTheme.gray_800,
              ),
            ),
          ],
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                NavigatorService.pushNamed(
                  AppRoutes.startQuizScreen,
                  arguments: {
                    'quizTitle': quiz.title,
                    'quizType': 'Custom Quizzes',
                    'totalQuestions': quiz.questionCount,
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: appTheme.red_700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.h),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                elevation: 0,
              ),
              child: Text(
                "Attempt Again",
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

class _ScoreboardSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizBankBloc, QuizBankState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Scoreboard",
              style: TextStyle(
                fontSize: 22.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(20.h),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE5E5),
                borderRadius: BorderRadius.circular(16.h),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total Quizzes Attempted",
                    style: TextStyle(
                      fontSize: 16.fSize,
                      fontFamily: 'Inter',
                      color: appTheme.black_900,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "${state.totalQuizzesAttempted}",
                    style: TextStyle(
                      fontSize: 48.fSize,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: appTheme.black_900,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  _BarChart(data: state.scoreboardData),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BarChart extends StatelessWidget {
  final List<int> data;

  const _BarChart({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    final maxValue = 50; // Max value from Y-axis
    final yAxisLabels = [5, 10, 20, 40, 50];
    final chartHeight = 150.h;

    return SizedBox(
      height: chartHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Y-axis labels
          SizedBox(
            width: 30.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: yAxisLabels.reversed.map((label) {
                return SizedBox(
                  height: chartHeight / yAxisLabels.length,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      label.toString().padLeft(2, '0'),
                      style: TextStyle(
                        fontSize: 12.fSize,
                        fontFamily: 'Inter',
                        color: appTheme.gray_800,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(width: 8.h),
          // Bars
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: data.map((value) {
                final height = (value / maxValue) * chartHeight;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2.h),
                    child: Container(
                      height: height.clamp(0, chartHeight),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            appTheme.red_700.withOpacity(0.3),
                            appTheme.red_700,
                          ],
                        ),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(4.h),
                          bottom: Radius.circular(4.h),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingActionButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        NavigatorService.pushNamed(AppRoutes.createCustomQuizScreen);
      },
      backgroundColor: appTheme.red_700,
      child: Icon(Icons.add, color: Colors.white, size: 28.h),
    );
  }
}

