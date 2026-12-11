import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {
      'name': 'Stephen Amarillo',
      'post': 'November 26',
      'description': 'liked your post',
      'profileImageUrl': 'assets/images/op1.png',
    },
    {
      'name': 'Frances Soriano',
      'post': 'November 25',
      'description': 'commented on your photo',
      'profileImageUrl': 'assets/images/op2.png',
    },
    {
      'name': 'Hallee Burton',
      'post': 'November 25',
      'description': 'shared your post',
      'profileImageUrl': 'assets/images/op3.png',
    },
    {
      'name': 'Jape',
      'post': 'November 24',
      'description': 'mentioned you in a comment',
      'profileImageUrl': 'assets/images/op4.png',
    },
    {
      'name': 'Emily Escasa',
      'post': 'November 24',
      'description': 'liked your comment',
      'profileImageUrl': 'assets/images/op5.png',
    },
    {
      'name': 'Juan Dela Cruz',
      'post': 'November 23',
      'description': 'sent you a friend request',
      'profileImageUrl': 'assets/images/op6.png',
    },
    {
      'name': 'Ana Kutis',
      'post': 'November 23',
      'description': 'tagged you in a photo',
      'profileImageUrl': 'assets/images/op7.png',
    },
    {
      'name': 'Mark Aeron Gwen',
      'post': 'November 22',
      'description': 'liked your post',
      'profileImageUrl': 'assets/images/op8.png',
    },
    {
      'name': 'Liza Mona',
      'post': 'November 22',
      'description': 'commented on your post',
      'profileImageUrl': 'assets/images/op9.png',
    },
    {
      'name': 'Piolo Amarillo',
      'post': 'November 21',
      'description': 'shared your memory',
      'profileImageUrl': 'assets/images/op10.png',
    },
    {
      'name': 'JB Hipolito',
      'post': 'November 21',
      'description': 'liked your photo',
      'profileImageUrl': 'assets/images/op11.png',
    },
    {
      'name': 'Ethan De',
      'post': 'November 20',
      'description': 'invited you to an event',
      'profileImageUrl': 'assets/images/op12.png',
    },
    {
      'name': 'Rapido Ken',
      'post': 'November 20',
      'description': 'replied to your comment',
      'profileImageUrl': 'assets/images/op13.png',
    },
    {
      'name': 'Mar Alaman',
      'post': 'November 19',
      'description': 'liked your post',
      'profileImageUrl': 'assets/images/op14.png',
    },
    {
      'name': 'Marky Villa',
      'post': 'November 19',
      'description': 'mentioned you in a post',
      'profileImageUrl': 'assets/images/op15.png',
    },
    {
      'name': 'Ron Perez',
      'post': 'November 18',
      'description': 'commented on your post',
      'profileImageUrl': 'assets/images/op16.png',
    },
    {
      'name': 'Den Mark',
      'post': 'November 18',
      'description': 'liked your comment',
      'profileImageUrl': 'assets/images/op17.png',
    },
    {
      'name': 'Justin Marlo',
      'post': 'November 17',
      'description': 'sent you a friend request',
      'profileImageUrl': 'assets/images/op18.png',
    },
    {
      'name': 'Pali Leio',
      'post': 'November 17',
      'description': 'shared your post',
      'profileImageUrl': 'assets/images/op19.png',
    },
    {
      'name': 'Jes Per',
      'post': 'November 16',
      'description': 'tagged you in a post',
      'profileImageUrl': 'assets/images/op20.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return CustomInformation(
            name: item['name']!,
            post: 'Posted: ${item['post']!}',
            description: item['description']!,
            profileImageUrl: item['profileImageUrl'] ?? '',
            date: item['post']!,
          );
        },
      ),
    );
  }
}
