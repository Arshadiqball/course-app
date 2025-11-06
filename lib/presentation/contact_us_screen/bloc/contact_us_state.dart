import 'package:equatable/equatable.dart';

class SocialMediaItem {
  final String id;
  final String name;
  final String icon;
  final String details;
  final String? url;

  SocialMediaItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.details,
    this.url,
  });
}

class ContactUsState extends Equatable {
  final List<SocialMediaItem> socialMediaItems;

  const ContactUsState({
    this.socialMediaItems = const [],
  });

  ContactUsState copyWith({
    List<SocialMediaItem>? socialMediaItems,
  }) {
    return ContactUsState(
      socialMediaItems: socialMediaItems ?? this.socialMediaItems,
    );
  }

  @override
  List<Object?> get props => [socialMediaItems];
}

