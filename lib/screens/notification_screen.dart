import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';

// ===== NOTIFICATION DATA =====
class NotificationData {
  final String name;
  final String post;
  final String description;
  final String date;
  final String? imageUrl; // Enhancement 1: asset path or network URL

  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    this.imageUrl,
  });
}

const List<NotificationData> notificationList = [
  NotificationData(name: 'Annika Cielo', post: 'Photo', description: 'Liked your photo', date: 'December 15', imageUrl: 'assets/images/post2.jpg'),
  NotificationData(name: 'Roben Juanatas', post: 'Status', description: 'Commented: "Cute dog!"', date: 'December 15', imageUrl: 'assets/images/post1.jpg'),
  NotificationData(name: 'Cyrus Robles', post: 'Status', description: 'Shared your post', date: 'December 14', imageUrl: 'https://i.redd.it/q4ehl4s08f7e1.jpeg'),
  NotificationData(name: 'Angela Reyes', post: 'Photo', description: 'Reacted to your photo', date: 'December 5', imageUrl: 'assets/images/post3.jpg'),
  NotificationData(name: 'Jose Dela Cruz', post: 'Status', description: 'Tagged you in a post', date: 'December 3'),
  NotificationData(name: 'Sofia Garcia', post: 'Photo', description: 'Commented: "Ang ganda!"', date: 'December 2'),
  NotificationData(name: 'Mark Villanueva', post: 'Event', description: 'Invited you to an event', date: 'December 2'),
  NotificationData(name: 'Paolo Mendoza', post: 'Status', description: 'Liked your comment', date: 'December 1'),
  NotificationData(name: 'Kristine Bautista', post: 'Photo', description: 'Liked your photo', date: 'December 1'),
  NotificationData(name: 'Daniel Cruz', post: 'Status', description: 'Replied to your comment', date: 'November 30'),
  NotificationData(name: 'Lea Ramos', post: 'Status', description: 'Shared your post', date: 'November 29'),
  NotificationData(name: 'Ken Aquino', post: 'Photo', description: 'Tagged you in a photo', date: 'November 28'),
  NotificationData(name: 'Bea Navarro', post: 'Status', description: 'Reacted to your post', date: 'November 27'),
  NotificationData(name: 'Carlo Pascual', post: 'Event', description: 'Is attending your event', date: 'November 25'),
  NotificationData(name: 'Trisha Lim', post: 'Photo', description: 'Commented: "Wow, congrats!"', date: 'November 24'),
  NotificationData(name: 'Joel Santiago', post: 'Status', description: 'Liked your post', date: 'November 22'),
  NotificationData(name: 'Nina Flores', post: 'Photo', description: 'Liked your photo', date: 'November 20'),
  NotificationData(name: 'Rico Tan', post: 'Status', description: 'Mentioned you in a comment', date: 'November 18'),
  NotificationData(name: 'Hannah Cruz', post: 'Event', description: 'Invited you to a group', date: 'November 15'),
  NotificationData(name: 'Migs Castillo', post: 'Status', description: 'Reacted to your comment', date: 'November 12'),
];

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_BACKGROUND,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notificationList.length,
        separatorBuilder: (context, index) => const Divider(color: FB_SURFACE),
        itemBuilder: (context, index) {
          final item = notificationList[index];
          return CustomInformation(
            name: item.name,
            post: 'Posted: ${item.post}',
            description: item.description,
            date: item.date,
            imageUrl: item.imageUrl, // Enhancement 1: asset/network + fallback
          );
        },
      ),
    );
  }
}