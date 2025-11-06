import 'package:equatable/equatable.dart';

abstract class ContactUsEvent extends Equatable {
  const ContactUsEvent();

  @override
  List<Object?> get props => [];
}

class ContactUsInitialEvent extends ContactUsEvent {}

class CallUsEvent extends ContactUsEvent {}

class EmailUsEvent extends ContactUsEvent {}

class OpenSocialMediaEvent extends ContactUsEvent {
  final String socialMediaId;

  const OpenSocialMediaEvent(this.socialMediaId);

  @override
  List<Object?> get props => [socialMediaId];
}

