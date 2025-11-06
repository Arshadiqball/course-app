import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import 'bloc/splash_bloc.dart';
import 'models/splash_model.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<SplashBloc>(
      create: (context) => SplashBloc(SplashState(
        splashModel: SplashModel(),
        logoScale: 1.0,
      ))
        ..add(SplashInitialEvent()),
      child: SplashScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.red_100,
      body: BlocConsumer<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state.shouldNavigate == true) {
            NavigatorService.pushNamed(AppRoutes.onboardingScreen);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(top: 120.h, left: 28.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgGroup1321314671,
                    height: 40.h,
                    width: 40.h,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(right: 24.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgGroup1321314673,
                    height: 40.h,
                    width: 40.h,
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedScale(
                      scale: (state.logoScale ?? 1.0).toDouble(),
                      duration: Duration(milliseconds: 600),
                      curve: Curves.easeOutBack,
                      child: Container(
                        width: 140.h,
                        height: 140.h,
                        decoration: BoxDecoration(
                          color: appTheme.white_A700,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(Icons.medical_information,
                              size: 52.h, color: appTheme.red_700),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      "MedPros",
                      style: TextStyleHelper.instance.title20RegularRoboto
                          .copyWith(fontSize: 22.fSize, color: appTheme.red_700),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 60.h),
                  child: Opacity(
                    opacity: 0.2,
                    child: CustomImageView(
                      imagePath: ImageConstant.imgEllipse437,
                      height: 200.h,
                      width: 200.h,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
