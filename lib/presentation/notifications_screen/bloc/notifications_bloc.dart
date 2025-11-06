import 'package:flutter_bloc/flutter_bloc.dart';
import 'notifications_event.dart';
import 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc(NotificationsState initialState) : super(initialState) {
    on<NotificationsInitialEvent>(_onNotificationsInitialEvent);
  }

  void _onNotificationsInitialEvent(
    NotificationsInitialEvent event,
    Emitter<NotificationsState> emit,
  ) {
    // For demo purposes, show notifications. In real app, this would come from API
    final demoNotifications = [
      NotificationItem(
        id: '1',
        title: 'It is a long established fact that a',
        message: 'reader will be distracted',
        isRead: false,
      ),
      NotificationItem(
        id: '2',
        title: 'It is a long established fact that a',
        message: 'reader will be distracted',
        isRead: false,
      ),
      NotificationItem(
        id: '3',
        title: 'It is a long established fact that a',
        message: 'reader will be distracted',
        isRead: false,
      ),
    ];
    emit(state.copyWith(notifications: demoNotifications));
  }
}

