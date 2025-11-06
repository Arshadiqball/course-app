import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/edit_card_bloc.dart';
import 'bloc/edit_card_state.dart';
import 'bloc/edit_card_event.dart';

class EditCardScreen extends StatelessWidget {
  const EditCardScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<EditCardBloc>(
      create: (context) => EditCardBloc(EditCardState())
        ..add(EditCardInitialEvent()),
      child: const EditCardScreen(),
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
                        _CardForm(),
                        SizedBox(height: 32.h),
                        _SaveButton(),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ),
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
                "Edit Card",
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

class _CardForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditCardBloc, EditCardState>(
      builder: (context, state) {
        return Column(
          children: [
            _CardInput(
              hint: "Card Name",
              value: state.cardName,
              onChanged: (v) =>
                  context.read<EditCardBloc>().add(CardNameChangedEvent(v)),
            ),
            SizedBox(height: 16.h),
            _CardInput(
              hint: "Card Holder",
              value: state.cardHolder,
              onChanged: (v) =>
                  context.read<EditCardBloc>().add(CardHolderChangedEvent(v)),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _CardInput(
                    hint: "CCV",
                    value: state.ccv,
                    onChanged: (v) =>
                        context.read<EditCardBloc>().add(CcvChangedEvent(v)),
                  ),
                ),
                SizedBox(width: 12.h),
                Expanded(
                  child: _CardInput(
                    hint: "Exp",
                    value: state.exp,
                    onChanged: (v) =>
                        context.read<EditCardBloc>().add(ExpChangedEvent(v)),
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

class _CardInput extends StatelessWidget {
  final String hint;
  final String value;
  final ValueChanged<String>? onChanged;

  const _CardInput({
    required this.hint,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: value,
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hint,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.black_900.withOpacity(0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.black_900.withOpacity(0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.h),
          borderSide: BorderSide(color: appTheme.red_700, width: 1.5),
        ),
      ),
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16.fSize,
        color: appTheme.black_900,
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocListener<EditCardBloc, EditCardState>(
      listener: (context, state) {
        // Handle navigation after successful save if needed
      },
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            context.read<EditCardBloc>().add(SaveCardPressedEvent());
            NavigatorService.goBack();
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
            "Save",
            style: TextStyle(
              fontSize: 16.fSize,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}

