import 'package:ehco_app/pages/profile/settings_page.dart';
import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  // Sample notification data
  final List<NotificationItem> _notifications = [
    NotificationItem(
      title: "오징어게임 시즌 2 곧 출시",
      body: "넷플릭스에서 오징어게임 시즌 2가 다음 달 출시될 예정입니다.",
      timeAgo: "30분 전",
      type: NotificationType.news,
      read: false,
    ),
    NotificationItem(
      title: "박해수 팬미팅 알림",
      body: "관심 설정한 박해수의 온라인 팬미팅이 내일 진행됩니다.",
      timeAgo: "2시간 전",
      type: NotificationType.event,
      read: false,
    ),
    NotificationItem(
      title: "새로운 친구가 당신을 팔로우했습니다",
      body: "@minkyung이(가) 당신을 팔로우하기 시작했습니다.",
      timeAgo: "어제",
      type: NotificationType.social,
      read: true,
    ),
    NotificationItem(
      title: "배스트 셀렉션",
      body: "지난 주 가장 인기있었던 소식들을 확인해보세요.",
      timeAgo: "3일 전",
      type: NotificationType.recommendation,
      read: true,
    ),
    NotificationItem(
      title: "새로운 기능 업데이트",
      body: "EHCO 앱이 새로운 기능으로 업데이트되었습니다. 확인해보세요!",
      timeAgo: "5일 전",
      type: NotificationType.system,
      read: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "알림",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {
              // Navigate to notification settings
              Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SettingsPage(),
              ),
            );
            },
          ),
        ],
      ),
      body:
          _notifications.isEmpty
              ? const Center(
                child: Text(
                  "알림이 없습니다",
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
              )
              : ListView.builder(
                itemCount: _notifications.length,
                itemBuilder: (context, index) {
                  return NotificationTile(
                    notification: _notifications[index],
                    onTap: () {
                      // Mark as read when tapped
                      setState(() {
                        _notifications[index].read = true;
                      });
                      // TODO: Handle notification tap (e.g., navigate to related content)
                    },
                    onDismiss: () {
                      // Remove notification when dismissed
                      setState(() {
                        _notifications.removeAt(index);
                      });
                    },
                  );
                },
              ),
    );
  }
}

enum NotificationType { news, event, social, recommendation, system }

class NotificationItem {
  final String title;
  final String body;
  final String timeAgo;
  final NotificationType type;
  bool read;

  NotificationItem({
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.type,
    this.read = false,
  });

  // Get icon based on notification type
  IconData get typeIcon {
    switch (type) {
      case NotificationType.news:
        return Icons.newspaper;
      case NotificationType.event:
        return Icons.event;
      case NotificationType.social:
        return Icons.person_add;
      case NotificationType.recommendation:
        return Icons.star;
      case NotificationType.system:
        return Icons.system_update;
    }
  }

  // Get color based on notification type
  Color get typeColor {
    switch (type) {
      case NotificationType.news:
        return Colors.blue;
      case NotificationType.event:
        return Colors.purple;
      case NotificationType.social:
        return Colors.green;
      case NotificationType.recommendation:
        return Colors.amber;
      case NotificationType.system:
        return Colors.red;
    }
  }
}

class NotificationTile extends StatelessWidget {
  final NotificationItem notification;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(notification.title + notification.timeAgo),
      background: Container(
        color: Colors.red.shade900,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20.0),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss(),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          decoration: BoxDecoration(
            color: notification.read ? Colors.black : Colors.grey.shade900,
            border: const Border(
              bottom: BorderSide(color: Colors.grey, width: 0.2),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Notification type icon
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: notification.typeColor.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  notification.typeIcon,
                  color: notification.typeColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              // Notification content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  notification.read
                                      ? FontWeight.normal
                                      : FontWeight.bold,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!notification.read)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: notification.typeColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.body,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.timeAgo,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
