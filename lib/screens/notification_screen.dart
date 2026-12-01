import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:diaz_mobprog/widgets/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = List.generate(
    20,
    (index) => {
      'name': 'Sample Name ${index + 1}',
      'post': 'Sample Post ${index + 1}',
      'description': 'Sample description ${index + 1}',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return Column(
            children: [
              NotificationWidget(
                name: notification['name']!,
                post: notification['post']!,
                description: notification['description']!,
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
