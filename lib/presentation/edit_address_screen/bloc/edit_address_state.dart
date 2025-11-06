import 'package:equatable/equatable.dart';

class EditAddressState extends Equatable {
  final String streetAddress;
  final String city;
  final String state;
  final String zipCode;

  const EditAddressState({
    this.streetAddress = "2715 Ash Dr. San Jose",
    this.city = "San Jose",
    this.state = "South Dakota",
    this.zipCode = "83475",
  });

  EditAddressState copyWith({
    String? streetAddress,
    String? city,
    String? state,
    String? zipCode,
  }) {
    return EditAddressState(
      streetAddress: streetAddress ?? this.streetAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
    );
  }

  @override
  List<Object?> get props => [streetAddress, city, state, zipCode];
}

