import 'package:equatable/equatable.dart';

class UpdateInfoState extends Equatable {
  final String address;
  final String paymentInfo;

  const UpdateInfoState({
    this.address = "2715 Ash Dr. San Jose, South Dakota...",
    this.paymentInfo = "**** **** **** 2143",
  });

  UpdateInfoState copyWith({
    String? address,
    String? paymentInfo,
  }) {
    return UpdateInfoState(
      address: address ?? this.address,
      paymentInfo: paymentInfo ?? this.paymentInfo,
    );
  }

  @override
  List<Object?> get props => [address, paymentInfo];
}

