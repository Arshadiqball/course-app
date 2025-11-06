import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/scoreboard_bloc.dart';
import 'bloc/scoreboard_state.dart';
import 'bloc/scoreboard_event.dart';

class ScoreboardScreen extends StatelessWidget {
  const ScoreboardScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<ScoreboardBloc>(
      create: (context) => ScoreboardBloc(ScoreboardState())
        ..add(ScoreboardInitialEvent()),
      child: const ScoreboardScreen(),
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
                      _TotalQuizzesAttemptedCard(),
                      SizedBox(height: 20.h),
                      _BestScoreAndAccuracyRow(),
                      SizedBox(height: 20.h),
                      _TotalTimeSpentCard(),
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
                color: const Color(0xFFFFE5E5),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chevron_left, size: 24.h, color: appTheme.gray_800),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "Scoreboard",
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

class _TotalQuizzesAttemptedCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScoreboardBloc, ScoreboardState>(
      builder: (context, state) {
        return Container(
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Total Quizzes Attempted:",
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
                  fontSize: 36.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 24.h),
              _BarChart(
                data: state.quizzesAttemptedData,
                showYAxis: true,
                maxValue: 50,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BestScoreAndAccuracyRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScoreboardBloc, ScoreboardState>(
      builder: (context, state) {
        return Row(
          children: [
            Expanded(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Best Score:",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        fontFamily: 'Inter',
                        color: appTheme.black_900,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "${state.bestScore}%",
                      style: TextStyle(
                        fontSize: 32.fSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: appTheme.black_900,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    _BarChart(
                      data: state.bestScoreData,
                      showYAxis: false,
                      maxValue: 50,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 16.h),
            Expanded(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Average Accuracy:",
                      style: TextStyle(
                        fontSize: 14.fSize,
                        fontFamily: 'Inter',
                        color: appTheme.black_900,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "${state.averageAccuracy}%",
                      style: TextStyle(
                        fontSize: 32.fSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: appTheme.black_900,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    _BarChart(
                      data: state.averageAccuracyData,
                      showYAxis: false,
                      maxValue: 50,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TotalTimeSpentCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScoreboardBloc, ScoreboardState>(
      builder: (context, state) {
        return Container(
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Total Time Spent:",
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontFamily: 'Inter',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                state.totalTimeSpent,
                style: TextStyle(
                  fontSize: 36.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 24.h),
              _BarChart(
                data: state.timeSpentData,
                showYAxis: true,
                maxValue: 50,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BarChart extends StatelessWidget {
  final List<int> data;
  final bool showYAxis;
  final int maxValue;

  const _BarChart({
    required this.data,
    this.showYAxis = true,
    this.maxValue = 50,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    final yAxisLabels = [5, 10, 20, 40, 50];
    final chartHeight = showYAxis ? 120.h : 80.h;

    return SizedBox(
      height: chartHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (showYAxis) ...[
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
          ],
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: data.map((value) {
                final height = (value / maxValue) * chartHeight;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2.h),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        // Unfilled portion (lighter)
                        Container(
                          height: chartHeight,
                          decoration: BoxDecoration(
                            color: appTheme.red_700.withOpacity(0.1),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(4.h),
                              bottom: Radius.circular(4.h),
                            ),
                          ),
                        ),
                        // Filled portion (gradient)
                        Container(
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
                      ],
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

