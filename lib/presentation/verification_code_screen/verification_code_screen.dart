import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../widgets/password_updated_dialog.dart';
import 'bloc/verification_code_bloc.dart';

class VerificationCodeScreen extends StatelessWidget {
  const VerificationCodeScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<VerificationCodeBloc>(
      create: (context) => VerificationCodeBloc(VerificationCodeState())
        ..add(VerificationCodeInitialEvent()),
      child: const VerificationCodeScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerificationCodeBloc, VerificationCodeState>(
      listener: (context, state) {
        final code = state.code ?? ['', '', '', ''];
        final isCodeComplete = code.every((digit) => digit.isNotEmpty);
        final dialogShown = state.dialogShown ?? false;
        
        if (isCodeComplete && !dialogShown) {
          // Mark dialog as shown
          context.read<VerificationCodeBloc>().add(DialogShownEvent());
          
          // Small delay to ensure UI is updated
          Future.delayed(const Duration(milliseconds: 300), () {
            if (context.mounted) {
              PasswordUpdatedDialog.show(
                context,
                onConfirm: () {
                  NavigatorService.pushNamedAndRemoveUntil(
                    AppRoutes.loginScreen,
                    routePredicate: false,
                  );
                },
              );
            }
          });
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 16.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _BackButton(),
                            SizedBox(height: 18.h),
                            Center(
                              child: Container(
                                width: 100.h,
                                height: 100.h,
                                decoration: BoxDecoration(
                                  color: appTheme.red_700,
                                  borderRadius: BorderRadius.circular(24.h),
                                ),
                                child: Center(
                                  child: Icon(Icons.medical_information,
                                      color: appTheme.white_A700, size: 40.h),
                                ),
                              ),
                            ),
                            SizedBox(height: 18.h),
                            Center(
                              child: Text(
                                "Verification Code",
                                style: TextStyle(
                                  fontSize: 28.fSize,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Poppins',
                                  color: appTheme.black_900,
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Center(
                              child: Text(
                                "We need your Phone number so we can\nsend you the password reset code.",
                                style: TextStyle(
                                  fontSize: 14.fSize,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Inter',
                                  color: appTheme.gray_800,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            SizedBox(height: 32.h),
                            _CodeInputFields(),
                            SizedBox(height: 24.h),
                            _ConfirmButton(),
                            SizedBox(height: 16.h),
                            _ResendSection(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _NumericKeypad(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: () => NavigatorService.goBack(),
        child: Container(
          width: 56.h,
          height: 56.h,
          decoration: BoxDecoration(
            color: appTheme.grey200,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.chevron_left, size: 30.h, color: appTheme.black_900),
        ),
      ),
    );
  }
}

class _CodeInputFields extends StatelessWidget {
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());

  _CodeInputFields();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
      builder: (context, state) {
        final code = state.code ?? ['', '', '', ''];
        
        // Sync controllers with state
        for (int i = 0; i < 4; i++) {
          if (_controllers[i].text != code[i]) {
            _controllers[i].text = code[i];
          }
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (index) {
            return Container(
              width: 60.h,
              height: 60.h,
              margin: EdgeInsets.symmetric(horizontal: 8.h),
              child: TextField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                maxLength: 1,
                style: TextStyle(
                  fontSize: 24.fSize,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                  color: appTheme.black_900,
                ),
                decoration: InputDecoration(
                  counterText: '',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.h),
                    borderSide: BorderSide(
                      color: appTheme.grey200,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.h),
                    borderSide: BorderSide(
                      color: appTheme.grey200,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.h),
                    borderSide: BorderSide(
                      color: appTheme.red_700,
                      width: 2,
                    ),
                  ),
                ),
                onChanged: (value) {
                  final currentIndex = index;
                  if (value.isNotEmpty) {
                    context.read<VerificationCodeBloc>().add(
                        CodeDigitChangedEvent(currentIndex, value));
                    if (currentIndex < 3) {
                      _focusNodes[currentIndex + 1].requestFocus();
                    } else {
                      _focusNodes[currentIndex].unfocus();
                    }
                  } else {
                    context.read<VerificationCodeBloc>().add(
                        CodeDigitChangedEvent(currentIndex, ''));
                  }
                },
                onTap: () {
                  _focusNodes[index].requestFocus();
                },
              ),
            );
          }),
        );
      },
    );
  }
}

class _ConfirmButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
      builder: (context, state) {
        final code = state.code ?? ['', '', '', ''];
        final isCodeComplete = code.every((digit) => digit.isNotEmpty);
        
        return SizedBox(
          height: 56.h,
          child: ElevatedButton(
            onPressed: isCodeComplete
                ? () {
                    PasswordUpdatedDialog.show(
                      context,
                      onConfirm: () {
                        NavigatorService.pushNamedAndRemoveUntil(
                          AppRoutes.loginScreen,
                          routePredicate: false,
                        );
                      },
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: appTheme.red_700,
              foregroundColor: appTheme.white_A700,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.h),
              ),
              elevation: 0,
              disabledBackgroundColor: appTheme.red_700.withOpacity(0.5),
            ),
            child: Text(
              "Confirm",
              style: TextStyle(
                color: appTheme.white_A700,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 18.fSize,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ResendSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
      builder: (context, state) {
        final timer = state.resendTimer ?? 0;
        final canResend = state.canResend ?? false;
        final minutes = timer ~/ 60;
        final seconds = timer % 60;

        return Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Didn't get the code yet? ",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14.fSize,
                  color: appTheme.gray_800,
                ),
              ),
              GestureDetector(
                onTap: canResend
                    ? () => context.read<VerificationCodeBloc>().add(ResendCodeEvent())
                    : null,
                child: Text(
                  canResend
                      ? "Resend"
                      : "Resend (${minutes}:${seconds.toString().padLeft(2, '0')})",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w600,
                    color: canResend ? appTheme.red_800 : appTheme.red_800.withOpacity(0.6),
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

class _NumericKeypad extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appTheme.grey100,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.h),
          topRight: Radius.circular(20.h),
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.h),
      child: Column(
        children: [
          _KeypadRow(['1', '2', '3']),
          SizedBox(height: 12.h),
          _KeypadRow(['4', '5', '6']),
          SizedBox(height: 12.h),
          _KeypadRow(['7', '8', '9']),
          SizedBox(height: 12.h),
          _KeypadRow(['*', '0', 'backspace']),
        ],
      ),
    );
  }
}

class _KeypadRow extends StatelessWidget {
  final List<String> keys;
  const _KeypadRow(this.keys);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: keys.map((keyValue) {
        return _KeypadButton(
          buttonKey: keyValue,
          onTap: () {
            final bloc = context.read<VerificationCodeBloc>();
            final state = bloc.state;
            final code = List<String>.from(state.code ?? ['', '', '', '']);
            
            if (keyValue == 'backspace') {
              // Find last filled position
              for (int i = 3; i >= 0; i--) {
                if (code[i].isNotEmpty) {
                  bloc.add(CodeDigitChangedEvent(i, ''));
                  break;
                }
              }
            } else if (keyValue == '*') {
              // Do nothing for *
            } else {
              // Find first empty position
              for (int i = 0; i < 4; i++) {
                if (code[i].isEmpty) {
                  bloc.add(CodeDigitChangedEvent(i, keyValue));
                  break;
                }
              }
            }
          },
        );
      }).toList(),
    );
  }
}

class _KeypadButton extends StatelessWidget {
  final String buttonKey;
  final VoidCallback onTap;
  const _KeypadButton({required this.buttonKey, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80.h,
        height: 60.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.h),
        ),
        child: Center(
          child: buttonKey == 'backspace'
              ? Icon(Icons.backspace_outlined, size: 24.h, color: appTheme.black_900)
              : Text(
                  buttonKey,
                  style: TextStyle(
                    fontSize: 24.fSize,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                    color: appTheme.black_900,
                  ),
                ),
        ),
      ),
    );
  }
}

