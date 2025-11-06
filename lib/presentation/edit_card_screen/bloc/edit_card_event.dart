import 'package:equatable/equatable.dart';

abstract class EditCardEvent extends Equatable {
  const EditCardEvent();

  @override
  List<Object?> get props => [];
}

class EditCardInitialEvent extends EditCardEvent {}

class CardNameChangedEvent extends EditCardEvent {
  final String cardName;

  const CardNameChangedEvent(this.cardName);

  @override
  List<Object?> get props => [cardName];
}

class CardHolderChangedEvent extends EditCardEvent {
  final String cardHolder;

  const CardHolderChangedEvent(this.cardHolder);

  @override
  List<Object?> get props => [cardHolder];
}

class CcvChangedEvent extends EditCardEvent {
  final String ccv;

  const CcvChangedEvent(this.ccv);

  @override
  List<Object?> get props => [ccv];
}

class ExpChangedEvent extends EditCardEvent {
  final String exp;

  const ExpChangedEvent(this.exp);

  @override
  List<Object?> get props => [exp];
}

class SaveCardPressedEvent extends EditCardEvent {}

