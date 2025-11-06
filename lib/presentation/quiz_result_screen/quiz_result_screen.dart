import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/quiz_result_bloc.dart';
import 'bloc/quiz_result_state.dart';
import 'bloc/quiz_result_event.dart';
import 'dart:math' as math;

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final score = args?['score'] as int? ?? 46;
    final totalQuestions = args?['totalQuestions'] as int? ?? 50;

    return BlocProvider<QuizResultBloc>(
      create: (context) => QuizResultBloc(QuizResultState())
        ..add(QuizResultInitialEvent(
          score: score,
          totalQuestions: totalQuestions,
        )),
      child: const QuizResultScreen(),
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
                      _AchievementWheel(),
                      SizedBox(height: 32.h),
                      _ScoreDisplay(),
                      SizedBox(height: 24.h),
                      _CongratulationsMessage(),
                      SizedBox(height: 24.h),
                      _PointsEarned(),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ),
            _BackToHomeButton(),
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
              child: Icon(Icons.chevron_left, size: 24.h, color: appTheme.black_900),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "Result",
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

class _AchievementWheel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizResultBloc, QuizResultState>(
      builder: (context, state) {
        return SizedBox(
          height: 280.h,
          width: 280.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Dashed circle with dots
              CustomPaint(
                size: Size(280.h, 280.h),
                painter: _DashedCirclePainter(),
              ),
              // Achievement icons around the circle
              ..._buildAchievementIcons(280.h / 2),
              // Profile picture in center
              Container(
                width: 120.h,
                height: 120.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF80CBC4),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4.h),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/profile_placeholder.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person,
                        size: 60.h,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildAchievementIcons(double radius) {
    final icons = [
      Icons.school, // graduation cap
      Icons.lightbulb,
      Icons.attach_money, // dollar sign
      Icons.emoji_events, // trophy
      Icons.description, // diploma
      Icons.settings, // gear
      Icons.gps_fixed, // target
      Icons.flash_on, // lightning
      Icons.hourglass_empty, // hourglass
      Icons.military_tech, // medal
      Icons.star,
      Icons.workspace_premium,
    ];

    final iconPositions = <Widget>[];
    for (int i = 0; i < icons.length; i++) {
      final angle = (i * 2 * math.pi / icons.length) - math.pi / 2;
      final x = radius + (radius - 40.h) * math.cos(angle);
      final y = radius + (radius - 40.h) * math.sin(angle);

      iconPositions.add(
        Positioned(
          left: x - 20.h,
          top: y - 20.h,
          child: Container(
            width: 40.h,
            height: 40.h,
            decoration: BoxDecoration(
              color: appTheme.red_700,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icons[i],
              size: 20.h,
              color: Colors.white,
            ),
          ),
        ),
      );
    }
    return iconPositions;
  }
}

class _DashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFE5E5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    // Draw dashed circle
    final dashLength = 8.0;
    final dashSpace = 4.0;
    double startAngle = 0;
    final step = (dashLength + dashSpace) / radius;

    while (startAngle < 2 * math.pi) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        dashLength / radius,
        false,
        paint,
      );
      startAngle += step;
    }

    // Draw dots along the circle
    final dotPaint = Paint()
      ..color = const Color(0xFFFFB3BA)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 24; i++) {
      final angle = (i * 2 * math.pi / 24) - math.pi / 2;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      canvas.drawCircle(Offset(x, y), 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ScoreDisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizResultBloc, QuizResultState>(
      builder: (context, state) {
        return Column(
          children: [
            Text(
              "Your Score",
              style: TextStyle(
                fontSize: 18.fSize,
                fontFamily: 'Inter',
                color: appTheme.black_900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "${state.score}/${state.totalQuestions}",
              style: TextStyle(
                fontSize: 48.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: const Color(0xFF1E3A8A),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CongratulationsMessage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizResultBloc, QuizResultState>(
      builder: (context, state) {
        return Column(
          children: [
            Text(
              "Congratulations!",
              style: TextStyle(
                fontSize: 28.fSize,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins',
                color: const Color(0xFF1E3A8A),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              "Great job, ${state.userName}! You have done well",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.fSize,
                fontFamily: 'Inter',
                color: appTheme.gray_800,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PointsEarned extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizResultBloc, QuizResultState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE5E5),
            borderRadius: BorderRadius.circular(16.h),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.diamond,
                color: appTheme.red_700,
                size: 24.h,
              ),
              SizedBox(width: 12.h),
              Text(
                "${state.pointsEarned} Points",
                style: TextStyle(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  color: appTheme.red_700,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BackToHomeButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            NavigatorService.pushNamedAndRemoveUntil(
              AppRoutes.homeScreen,
              routePredicate: true,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: appTheme.red_700,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.h),
            ),
            padding: EdgeInsets.symmetric(vertical: 16.h),
            elevation: 0,
          ),
          child: Text(
            "Back to Home",
            style: TextStyle(
              fontSize: 18.fSize,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}

