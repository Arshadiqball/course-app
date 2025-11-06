import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'bloc/edit_address_bloc.dart';
import 'bloc/edit_address_state.dart';
import 'bloc/edit_address_event.dart';

class EditAddressScreen extends StatelessWidget {
  const EditAddressScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<EditAddressBloc>(
      create: (context) => EditAddressBloc(EditAddressState())
        ..add(EditAddressInitialEvent()),
      child: const EditAddressScreen(),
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
                        _AddressForm(),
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
                "Edit Address",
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

class _AddressForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditAddressBloc, EditAddressState>(
      builder: (context, state) {
        return Column(
          children: [
            _AddressInput(
              hint: "Street Address",
              value: state.streetAddress,
              onChanged: (v) => context
                  .read<EditAddressBloc>()
                  .add(StreetAddressChangedEvent(v)),
            ),
            SizedBox(height: 16.h),
            _AddressInput(
              hint: "City",
              value: state.city,
              onChanged: (v) =>
                  context.read<EditAddressBloc>().add(CityChangedEvent(v)),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _AddressInput(
                    hint: "State",
                    value: state.state,
                    onChanged: (v) =>
                        context.read<EditAddressBloc>().add(StateChangedEvent(v)),
                  ),
                ),
                SizedBox(width: 12.h),
                Expanded(
                  child: _AddressInput(
                    hint: "Zip Code",
                    value: state.zipCode,
                    onChanged: (v) =>
                        context.read<EditAddressBloc>().add(ZipCodeChangedEvent(v)),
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

class _AddressInput extends StatelessWidget {
  final String hint;
  final String value;
  final ValueChanged<String>? onChanged;

  const _AddressInput({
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
    return BlocListener<EditAddressBloc, EditAddressState>(
      listener: (context, state) {
        // Handle navigation after successful save if needed
      },
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            context.read<EditAddressBloc>().add(SaveAddressPressedEvent());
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

