import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';
import './bloc/onboarding_bloc.dart';
import './models/onboarding_model.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<OnboardingBloc>(
      create: (context) => OnboardingBloc(OnboardingState(
        onboardingModel: OnboardingModel(),
      ))
        ..add(OnboardingInitialEvent()),
      child: OnboardingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.red_700,
      body: BlocConsumer<OnboardingBloc, OnboardingState>(
        listener: (context, state) {
          if (state.shouldNavigateToLogin ?? false) {
            NavigatorService.pushNamed(AppRoutes.loginScreen);
          }
        },
        builder: (context, state) {
          return Container(
            width: double.infinity,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      height: 786.h,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              margin: EdgeInsets.only(top: 206.h),
                              child: CustomImageView(
                                imagePath:
                                    ImageConstant.imgGroup1321314672WhiteA700,
                                height: 124.h,
                                width: 118.h,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              margin: EdgeInsets.only(right: 62.h),
                              child: CustomImageView(
                                imagePath: ImageConstant.imgGroup1321314679,
                                height: 104.h,
                                width: 108.h,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              margin: EdgeInsets.only(top: 136.h),
                              padding: EdgeInsets.all(56.h),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(ImageConstant.imgVector),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(top: 76.h),
                                    width: 262.h,
                                    height: 262.h,
                                    decoration: BoxDecoration(
                                      color: appTheme.blue_gray_100,
                                      borderRadius:
                                          BorderRadius.circular(130.h),
                                    ),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        CustomImageView(
                                          imagePath: ImageConstant.img315171,
                                          height: 262.h,
                                          width: 262.h,
                                          radius: BorderRadius.circular(130.h),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 52.h),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Your Personalized\nLearning Hub",
                                    style: TextStyleHelper
                                        .instance.headline26SemiBoldPoppins
                                        .copyWith(height: 1.08),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 24.h),
                                  Text(
                                    "It is a long established fact that a reader will be distracted by the readable content.",
                                    style: TextStyleHelper
                                        .instance.body12RegularInter
                                        .copyWith(height: 1.5),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 102.h),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "Already have an account ?",
                                          style: TextStyleHelper
                                              .instance.body14RegularInter
                                              .copyWith(height: 1.43),
                                        ),
                                        TextSpan(
                                          text: " ",
                                          style: TextStyleHelper
                                              .instance.body14RegularInter
                                              .copyWith(height: 1.43),
                                        ),
                                        TextSpan(
                                          text: "Log In",
                                          style: TextStyleHelper
                                              .instance.body14SemiBoldInter
                                              .copyWith(height: 1.43),
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.left,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              margin: EdgeInsets.only(top: 60.h),
                              width: 114.h,
                              height: 222.h,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image:
                                      AssetImage(ImageConstant.imgEllipse439),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  CustomImageView(
                                    imagePath: ImageConstant.imgImage287,
                                    height: 222.h,
                                    width: 114.h,
                                    radius: BorderRadius.circular(56.h),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              margin: EdgeInsets.only(top: 44.h, left: 40.h),
                              child: CustomImageView(
                                imagePath: ImageConstant.imgGroup1321314677,
                                height: 182.h,
                                width: 182.h,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 18.h),
                  child: Column(
                    children: [
                      CustomButton(
                        text: "Login",
                        width: double.infinity,
                        backgroundColor: appTheme.white_A700,
                        textColor: appTheme.red_800,
                        borderRadius: 22.h,
                        padding: EdgeInsets.symmetric(
                            horizontal: 30.h, vertical: 10.h),
                        margin: EdgeInsets.only(bottom: 12.h),
                        fontSize: 14.fSize,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        onPressed: () {
                          context
                              .read<OnboardingBloc>()
                              .add(LoginButtonPressedEvent());
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
