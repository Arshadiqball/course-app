import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/start_quiz_bloc.dart';
import 'bloc/start_quiz_state.dart';
import 'bloc/start_quiz_event.dart';

class StartQuizScreen extends StatelessWidget {
  const StartQuizScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final quizTitle = args?['quizTitle'] as String? ?? "Quiz";
    final quizType = args?['quizType'] as String? ?? "Mock Quizzes";
    final totalQuestions = args?['totalQuestions'] as int? ?? 50;

    return BlocProvider<StartQuizBloc>(
      create: (context) => StartQuizBloc(StartQuizState())
        ..add(StartQuizInitialEvent(
          quizTitle: quizTitle,
          quizType: quizType,
          totalQuestions: totalQuestions,
        )),
      child: const StartQuizScreen(),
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
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.h),
                    child: Column(
                      children: [
                        SizedBox(height: 32.h),
                        _QuestionArea(),
                        SizedBox(height: 40.h),
                        _AnswerInputSection(),
                        SizedBox(height: 100.h), // Space for submit button
                      ],
                    ),
                  ),
                ),
              ),
              _SubmitButton(),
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
    return BlocBuilder<StartQuizBloc, StartQuizState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 12.h),
          child: Column(
            children: [
              Row(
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
                        state.quizTitle,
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
              SizedBox(height: 8.h),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E3A8A),
                    borderRadius: BorderRadius.circular(16.h),
                  ),
                  child: Text(
                    state.quizType,
                    style: TextStyle(
                      fontSize: 12.fSize,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuestionArea extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StartQuizBloc, StartQuizState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question Text
            Text(
              state.currentQuestion,
              style: TextStyle(
                fontSize: 20.fSize,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: appTheme.black_900,
                height: 1.5,
              ),
            ),
            SizedBox(height: 24.h),
            // Progress Indicator
            Row(
              children: [
                Text(
                  (state.currentQuestionIndex + 1).toString().padLeft(2, '0'),
                  style: TextStyle(
                    fontSize: 16.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: const Color(0xFF2196F3),
                  ),
                ),
                SizedBox(width: 12.h),
                Expanded(
                  child: Container(
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2196F3),
                      borderRadius: BorderRadius.circular(2.h),
                    ),
                  ),
                ),
                SizedBox(width: 12.h),
                Text(
                  state.totalQuestions.toString().padLeft(2, '0'),
                  style: TextStyle(
                    fontSize: 16.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: const Color(0xFF2196F3),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _AnswerInputSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StartQuizBloc, StartQuizState>(
      builder: (context, state) {
        return Stack(
          children: [
            // Multi-layered card effect
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 8.h,
                margin: EdgeInsets.symmetric(horizontal: 8.h),
                decoration: BoxDecoration(
                  color: appTheme.red_700.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20.h),
                ),
              ),
            ),
            Positioned(
              bottom: 4.h,
              left: 0,
              right: 0,
              child: Container(
                height: 8.h,
                margin: EdgeInsets.symmetric(horizontal: 4.h),
                decoration: BoxDecoration(
                  color: appTheme.red_700.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20.h),
                ),
              ),
            ),
            // Main card
            Container(
              padding: EdgeInsets.all(24.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    appTheme.red_700.withOpacity(0.8),
                    appTheme.red_700,
                  ],
                ),
                borderRadius: BorderRadius.circular(20.h),
                boxShadow: [
                  BoxShadow(
                    color: appTheme.red_700.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  TextField(
                    onChanged: (value) {
                      context.read<StartQuizBloc>().add(AnswerChangedEvent(value));
                    },
                    controller: TextEditingController(text: state.answer),
                    style: TextStyle(
                      fontSize: 18.fSize,
                      fontFamily: 'Inter',
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      hintText: "Type your answer...",
                      hintStyle: TextStyle(
                        fontSize: 18.fSize,
                        fontFamily: 'Inter',
                        color: Colors.white.withOpacity(0.7),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        // Handle speaker button tap
                      },
                      child: Container(
                        width: 48.h,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.volume_up,
                          color: appTheme.red_700,
                          size: 24.h,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SubmitButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StartQuizBloc, StartQuizState>(
      builder: (context, state) {
        if (state.answer.trim().isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 16.h),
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
                final state = context.read<StartQuizBloc>().state;
                // For demo, calculate a score (you can implement actual scoring logic)
                final score = state.totalQuestions - 4; // Demo score
                NavigatorService.pushNamed(
                  AppRoutes.quizResultScreen,
                  arguments: {
                    'score': score,
                    'totalQuestions': state.totalQuestions,
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: appTheme.red_700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.h),
                ),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                elevation: 0,
              ),
              child: Text(
                "Submit Your",
                style: TextStyle(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

