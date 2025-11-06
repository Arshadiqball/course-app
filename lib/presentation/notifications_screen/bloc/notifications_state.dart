import 'package:equatable/equatable.dart';

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    this.isRead = false,
  });
}

class NotificationsState extends Equatable {
  final List<NotificationItem> notifications;

  const NotificationsState({
    this.notifications = const [],
  });

  bool get hasNotifications => notifications.isNotEmpty;

  NotificationsState copyWith({
    List<NotificationItem>? notifications,
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
    );
  }

  @override
  List<Object?> get props => [notifications];
}

