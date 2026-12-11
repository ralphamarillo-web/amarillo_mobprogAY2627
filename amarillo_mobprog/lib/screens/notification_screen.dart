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
      'profileImageUrl': 'assets/images/op1.jpg',
    },
    {
      'name': 'Frances Soriano',
      'post': 'November 25',
      'description': 'commented on your photo',
      'profileImageUrl': 'assets/images/op2.jpg',
    },
    {
      'name': 'Hallee Burton',
      'post': 'November 25',
      'description': 'shared your post',
      'profileImageUrl': 'assets/images/op3.jpg',
    },
    {
      'name': 'Jape',
      'post': 'November 24',
      'description': 'mentioned you in a comment',
      'profileImageUrl': 'assets/images/op4.jpg',
    },
    {
      'name': 'Emily Escasa',
      'post': 'November 24',
      'description': 'liked your comment',
      'profileImageUrl': 'assets/images/op5.jpg',
    },
    {
      'name': 'Juan Dela Cruz',
      'post': 'November 23',
      'description': 'sent you a friend request',
      'profileImageUrl': 'assets/images/op6.jpg',
    },
    {
      'name': 'Ana Kutis',
      'post': 'November 23',
      'description': 'tagged you in a photo',
      'profileImageUrl': 'assets/images/op7.jpg',
    },
    {
      'name': 'Mark Aeron Gwen',
      'post': 'November 22',
      'description': 'liked your post',
      'profileImageUrl': 'assets/images/op8.jpg',
    },
    {
      'name': 'Liza Mona',
      'post': 'November 22',
      'description': 'commented on your post',
      'profileImageUrl': 'assets/images/op9.jpg',
    },
    {
      'name': 'Piolo Amarillo',
      'post': 'November 21',
      'description': 'shared your memory',
      'profileImageUrl': 'assets/images/op10.jpg',
    },
    {
      'name': 'JB Hipolito',
      'post': 'November 21',
      'description': 'liked your photo',
      'profileImageUrl': 'assets/images/op11.jpg',
    },
    {
      'name': 'Ethan De',
      'post': 'November 20',
      'description': 'invited you to an event',
      'profileImageUrl': 'assets/images/op12.jpg',
    },
    {
      'name': 'Rapido Ken',
      'post': 'November 20',
      'description': 'replied to your comment',
      'profileImageUrl': 'assets/images/op13.jpg',
    },
    {
      'name': 'Mar Alaman',
      'post': 'November 19',
      'description': 'liked your post',
      'profileImageUrl': 'assets/images/op14.jpg',
    },
    {
      'name': 'Marky Villa',
      'post': 'November 19',
      'description': 'mentioned you in a post',
      'profileImageUrl': 'assets/images/op15.jpg',
    },
    {
      'name': 'Ron Perez',
      'post': 'November 18',
      'description': 'commented on your post',
      'profileImageUrl': 'assets/images/op16.jpg',
    },
    {
      'name': 'Den Mark',
      'post': 'November 18',
      'description': 'liked your comment',
      'profileImageUrl': 'assets/images/op17.jpg',
    },
    {
      'name': 'Justin Marlo',
      'post': 'November 17',
      'description': 'sent you a friend request',
      'profileImageUrl': 'assets/images/op18.jpg',
    },
    {
      'name': 'Pali Leio',
      'post': 'November 17',
      'description': 'shared your post',
      'profileImageUrl': 'assets/images/op19.jpg',
    },
    {
      'name': 'Jes Per',
      'post': 'November 16',
      'description': 'tagged you in a post',
      'profileImageUrl': 'assets/images/op20.jpg',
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
