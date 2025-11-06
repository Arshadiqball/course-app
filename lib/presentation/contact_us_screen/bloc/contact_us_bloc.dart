import 'package:flutter_bloc/flutter_bloc.dart';
import 'contact_us_event.dart';
import 'contact_us_state.dart';

class ContactUsBloc extends Bloc<ContactUsEvent, ContactUsState> {
  ContactUsBloc(ContactUsState initialState) : super(initialState) {
    on<ContactUsInitialEvent>(_onContactUsInitialEvent);
    on<CallUsEvent>(_onCallUsEvent);
    on<EmailUsEvent>(_onEmailUsEvent);
    on<OpenSocialMediaEvent>(_onOpenSocialMediaEvent);
  }

  void _onContactUsInitialEvent(
    ContactUsInitialEvent event,
    Emitter<ContactUsState> emit,
  ) {
    final socialMediaItems = [
      SocialMediaItem(
        id: 'instagram',
        name: 'Instagram',
        icon: 'instagram',
        details: '4,6K Followers • 118 Posts',
      ),
      SocialMediaItem(
        id: 'telegram',
        name: 'Telegram',
        icon: 'telegram',
        details: '1,3K Followers • 85 Posts',
      ),
      SocialMediaItem(
        id: 'facebook',
        name: 'Facebook',
        icon: 'facebook',
        details: '3,8K Followers • 136 Posts',
      ),
      SocialMediaItem(
        id: 'whatsapp',
        name: 'WhatsUp',
        icon: 'whatsapp',
        details: 'Available Mon-Fri • 9-17',
      ),
    ];

    emit(state.copyWith(socialMediaItems: socialMediaItems));
  }

  void _onCallUsEvent(
    CallUsEvent event,
    Emitter<ContactUsState> emit,
  ) {
    // Handle call action
    emit(state);
  }

  void _onEmailUsEvent(
    EmailUsEvent event,
    Emitter<ContactUsState> emit,
  ) {
    // Handle email action
    emit(state);
  }

  void _onOpenSocialMediaEvent(
    OpenSocialMediaEvent event,
    Emitter<ContactUsState> emit,
  ) {
    // Handle social media link opening
    emit(state);
  }
}

