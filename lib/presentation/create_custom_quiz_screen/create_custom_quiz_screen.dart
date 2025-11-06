import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/create_custom_quiz_bloc.dart';
import 'bloc/create_custom_quiz_state.dart';
import 'bloc/create_custom_quiz_event.dart';

class CreateCustomQuizScreen extends StatelessWidget {
  const CreateCustomQuizScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<CreateCustomQuizBloc>(
      create: (context) => CreateCustomQuizBloc(CreateCustomQuizState())
        ..add(CreateCustomQuizInitialEvent()),
      child: const CreateCustomQuizScreen(),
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
                      _QuizNameInput(),
                      SizedBox(height: 16.h),
                      _CategorySelection(),
                      SizedBox(height: 16.h),
                      _NumberOfQuestionsSlider(),
                      SizedBox(height: 16.h),
                      _DifficultyLevelSelection(),
                      SizedBox(height: 100.h), // Space for buttons
                    ],
                  ),
                ),
              ),
            ),
            _ActionButtons(),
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
                "Create Custom Quiz",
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

class _QuizNameInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateCustomQuizBloc, CreateCustomQuizState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(20.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.h),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            onChanged: (value) {
              context.read<CreateCustomQuizBloc>().add(QuizNameChangedEvent(value));
            },
            controller: TextEditingController(text: state.quizName),
            decoration: InputDecoration(
              hintText: "Enter Quiz Name",
              hintStyle: TextStyle(
                fontSize: 16.fSize,
                fontFamily: 'Inter',
                color: appTheme.gray_800,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.h),
                borderSide: BorderSide(color: appTheme.grey200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.h),
                borderSide: BorderSide(color: appTheme.grey200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.h),
                borderSide: BorderSide(color: appTheme.red_700),
              ),
              filled: true,
              fillColor: appTheme.grey200,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
            ),
            style: TextStyle(
              fontSize: 16.fSize,
              fontFamily: 'Inter',
              color: appTheme.black_900,
            ),
          ),
        );
      },
    );
  }
}

class _CategorySelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateCustomQuizBloc, CreateCustomQuizState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(20.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.h),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: GestureDetector(
            onTap: () {
              _showCategoryDialog(context, state);
            },
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    state.selectedCategory ?? "Select Category / Subject",
                    style: TextStyle(
                      fontSize: 16.fSize,
                      fontFamily: 'Inter',
                      color: state.selectedCategory != null
                          ? appTheme.black_900
                          : appTheme.gray_800,
                    ),
                  ),
                ),
                Icon(Icons.keyboard_arrow_down, size: 24.h, color: appTheme.gray_800),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCategoryDialog(BuildContext context, CreateCustomQuizState state) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          "Select Category",
          style: TextStyle(
            fontSize: 20.fSize,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: state.categories.length,
            itemBuilder: (context, index) {
              final category = state.categories[index];
              return ListTile(
                title: Text(
                  category,
                  style: TextStyle(
                    fontSize: 16.fSize,
                    fontFamily: 'Inter',
                  ),
                ),
                onTap: () {
                  context.read<CreateCustomQuizBloc>().add(CategorySelectedEvent(category));
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NumberOfQuestionsSlider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateCustomQuizBloc, CreateCustomQuizState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(20.h),
          decoration: BoxDecoration(
            color: Colors.white,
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
                "Number of Questions",
                style: TextStyle(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Text(
                    state.numberOfQuestions.toString().padLeft(2, '0'),
                    style: TextStyle(
                      fontSize: 16.fSize,
                      fontFamily: 'Inter',
                      color: appTheme.black_900,
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: state.numberOfQuestions.toDouble(),
                      min: 1,
                      max: 50,
                      divisions: 49,
                      activeColor: const Color(0xFF1E3A8A),
                      inactiveColor: appTheme.grey200,
                      onChanged: (value) {
                        context.read<CreateCustomQuizBloc>().add(
                              NumberOfQuestionsChangedEvent(value.toInt()),
                            );
                      },
                    ),
                  ),
                  Text(
                    "50",
                    style: TextStyle(
                      fontSize: 16.fSize,
                      fontFamily: 'Inter',
                      color: appTheme.black_900,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                "Select how many questions you want",
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontFamily: 'Inter',
                  color: appTheme.gray_800,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DifficultyLevelSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateCustomQuizBloc, CreateCustomQuizState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(20.h),
          decoration: BoxDecoration(
            color: Colors.white,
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
                "Difficulty Level",
                style: TextStyle(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                  color: appTheme.black_900,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: _DifficultyOption(
                      label: "Easy",
                      isSelected: state.difficultyLevel == "Easy",
                      onTap: () {
                        context.read<CreateCustomQuizBloc>().add(
                              DifficultyLevelChangedEvent("Easy"),
                            );
                      },
                    ),
                  ),
                  SizedBox(width: 12.h),
                  Expanded(
                    child: _DifficultyOption(
                      label: "Medium",
                      isSelected: state.difficultyLevel == "Medium",
                      onTap: () {
                        context.read<CreateCustomQuizBloc>().add(
                              DifficultyLevelChangedEvent("Medium"),
                            );
                      },
                    ),
                  ),
                  SizedBox(width: 12.h),
                  Expanded(
                    child: _DifficultyOption(
                      label: "Hard",
                      isSelected: state.difficultyLevel == "Hard",
                      onTap: () {
                        context.read<CreateCustomQuizBloc>().add(
                              DifficultyLevelChangedEvent("Hard"),
                            );
                      },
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

class _DifficultyOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _DifficultyOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? appTheme.grey200 : appTheme.grey200,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12.h),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 20.h,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? appTheme.red_700 : Colors.transparent,
                border: isSelected
                    ? null
                    : Border.all(
                        color: appTheme.gray_800,
                        width: 2,
                      ),
              ),
              child: isSelected
                  ? Icon(Icons.check, size: 14.h, color: Colors.white)
                  : null,
            ),
            SizedBox(width: 8.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 16.fSize,
                fontFamily: 'Inter',
                color: appTheme.black_900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateCustomQuizBloc, CreateCustomQuizState>(
      builder: (context, state) {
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
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: state.isValid
                      ? () {
                          context.read<CreateCustomQuizBloc>().add(StartQuizNowEvent());
                          NavigatorService.pushNamed(
                            AppRoutes.startQuizScreen,
                            arguments: {
                              'quizTitle': state.quizName,
                              'quizType': 'Custom Quizzes',
                              'totalQuestions': state.numberOfQuestions,
                            },
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.red,
                    disabledForegroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.h),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    elevation: 0,
                  ),
                  child: Text(
                    "Start Quiz Now",
                    style: TextStyle(
                      fontSize: 18.fSize,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.h),
              Expanded(
                child: ElevatedButton(
                  onPressed: state.isValid
                      ? () {
                          context.read<CreateCustomQuizBloc>().add(SaveQuizEvent());
                          NavigatorService.goBack();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.blue,
                    disabledForegroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.h),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    elevation: 0,
                  ),
                  child: Text(
                    "Save Quiz",
                    style: TextStyle(
                      fontSize: 18.fSize,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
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

