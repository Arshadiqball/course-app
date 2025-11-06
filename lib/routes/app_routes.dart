import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/onboarding_screen/onboarding_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/signup_screen/signup_screen.dart';
import '../presentation/reset_password_screen/reset_password_screen.dart';
import '../presentation/verification_code_screen/verification_code_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/course_buy_screen/course_buy_screen.dart';
import '../presentation/my_courses_screen/my_courses_screen.dart';
import '../presentation/course_lectures_screen/course_lectures_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/edit_profile_screen/edit_profile_screen.dart';
import '../presentation/profile_main_screen/profile_main_screen.dart';
import '../presentation/change_password_screen/change_password_screen.dart';
import '../presentation/update_info_screen/update_info_screen.dart';
import '../presentation/edit_address_screen/edit_address_screen.dart';
import '../presentation/edit_card_screen/edit_card_screen.dart';
import '../presentation/my_favorites_screen/my_favorites_screen.dart';
import '../presentation/notifications_screen/notifications_screen.dart';
import '../presentation/checkout_screen/checkout_screen.dart';
import '../presentation/quiz_bank_screen/quiz_bank_screen.dart';
import '../presentation/start_quiz_screen/start_quiz_screen.dart';
import '../presentation/quiz_result_screen/quiz_result_screen.dart';
import '../presentation/scoreboard_screen/scoreboard_screen.dart';
import '../presentation/contact_us_screen/contact_us_screen.dart';
import '../presentation/create_custom_quiz_screen/create_custom_quiz_screen.dart';

class AppRoutes {
  static const String splashScreen = '/splash_screen';
  static const String onboardingScreen = '/onboarding_screen';
  static const String loginScreen = '/login_screen';
  static const String signupScreen = '/signup_screen';
  static const String resetPasswordScreen = '/reset_password_screen';
  static const String verificationCodeScreen = '/verification_code_screen';
  static const String homeScreen = '/home_screen';
  static const String courseBuyScreen = '/course_buy_screen';
  static const String myCoursesScreen = '/my_courses_screen';
  static const String courseLecturesScreen = '/course_lectures_screen';
  static const String profileScreen = '/profile_screen';
  static const String profileMainScreen = '/profile_main_screen';
  static const String editProfileScreen = '/edit_profile_screen';
  static const String changePasswordScreen = '/change_password_screen';
  static const String updateInfoScreen = '/update_info_screen';
  static const String editAddressScreen = '/edit_address_screen';
  static const String editCardScreen = '/edit_card_screen';
  static const String myFavoritesScreen = '/my_favorites_screen';
  static const String notificationsScreen = '/notifications_screen';
  static const String checkoutScreen = '/checkout_screen';
  static const String quizBankScreen = '/quiz_bank_screen';
  static const String startQuizScreen = '/start_quiz_screen';
  static const String quizResultScreen = '/quiz_result_screen';
  static const String scoreboardScreen = '/scoreboard_screen';
  static const String contactUsScreen = '/contact_us_screen';
  static const String createCustomQuizScreen = '/create_custom_quiz_screen';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
        splashScreen: SplashScreen.builder,
        onboardingScreen: OnboardingScreen.builder,
        loginScreen: LoginScreen.builder,
        signupScreen: SignUpScreen.builder,
        resetPasswordScreen: ResetPasswordScreen.builder,
        verificationCodeScreen: VerificationCodeScreen.builder,
        homeScreen: HomeScreen.builder,
        courseBuyScreen: CourseBuyScreen.builder,
        myCoursesScreen: MyCoursesScreen.builder,
        courseLecturesScreen: CourseLecturesScreen.builder,
        profileScreen: ProfileScreen.builder,
        profileMainScreen: ProfileMainScreen.builder,
        editProfileScreen: EditProfileScreen.builder,
        changePasswordScreen: ChangePasswordScreen.builder,
        updateInfoScreen: UpdateInfoScreen.builder,
        editAddressScreen: EditAddressScreen.builder,
        editCardScreen: EditCardScreen.builder,
        myFavoritesScreen: MyFavoritesScreen.builder,
        notificationsScreen: NotificationsScreen.builder,
        checkoutScreen: CheckoutScreen.builder,
        quizBankScreen: QuizBankScreen.builder,
        startQuizScreen: StartQuizScreen.builder,
        quizResultScreen: QuizResultScreen.builder,
        scoreboardScreen: ScoreboardScreen.builder,
        contactUsScreen: ContactUsScreen.builder,
        createCustomQuizScreen: CreateCustomQuizScreen.builder,
        initialRoute: SplashScreen.builder,
      };
}
