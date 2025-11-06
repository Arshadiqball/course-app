import 'package:equatable/equatable.dart';

class EditCardState extends Equatable {
  final String cardName;
  final String cardHolder;
  final String ccv;
  final String exp;

  const EditCardState({
    this.cardName = "Visa",
    this.cardHolder = "John Doe",
    this.ccv = "123",
    this.exp = "12/25",
  });

  EditCardState copyWith({
    String? cardName,
    String? cardHolder,
    String? ccv,
    String? exp,
  }) {
    return EditCardState(
      cardName: cardName ?? this.cardName,
      cardHolder: cardHolder ?? this.cardHolder,
      ccv: ccv ?? this.ccv,
      exp: exp ?? this.exp,
    );
  }

  @override
  List<Object?> get props => [cardName, cardHolder, ccv, exp];
}

