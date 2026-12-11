import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Stephen Amarillo',
          postContent: 'Wazzup!',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/post1.jpg',
          profileImageUrl: 'assets/images/op1.jpg',
        ),
        PostCard(
          userName: 'Frances Soriano',
          postContent: 'Merry Haysler!',
          numOfLikes: 200,
          imageUrl: 'assets/images/post2.jpg',
          profileImageUrl: 'assets/images/op2.jpg',
          date: 'December 25',
        ),
        PostCard(
          userName: 'Hallee Burton',
          postContent: 'Nyay!',
          numOfLikes: 45,
          imageUrl: 'assets/images/post3.jpg',
          profileImageUrl: 'assets/images/op3.jpg',
          date: 'November 2',
        ),
        PostCard(
          userName: 'Jape',
          postContent: 'Sheeeeesh',
          numOfLikes: 312,
          imageUrl: 'assets/images/post4.jpg',
          profileImageUrl: 'assets/images/op4.jpg',
          date: 'December 2',
        ),
        PostCard(
          userName: 'Emily Escasa',
          postContent: 'Ikaw naba si Mr. Right?',
          numOfLikes: 87,
          imageUrl: 'assets/images/post5.jpg',
          profileImageUrl: 'assets/images/op5.jpg',
          date: 'November 20',
        ),
        PostCard(
          userName: 'Juan Dela Cruz',
          postContent: 'Ang bakal na Krus!.',
          numOfLikes: 999,
          imageUrl: 'assets/images/post6.jpg',
          profileImageUrl: 'assets/images/op6.jpg',
          date: 'November 18',
        ),
        PostCard(
          userName: 'Ana Kutis',
          postContent: 'Anyone up for a study group tonight?',
          numOfLikes: 23,
          imageUrl: 'assets/images/post7.jpg',
          profileImageUrl: 'assets/images/op7.jpg',
          date: 'November 15',
        ),
        PostCard(
          userName: 'Mark Aeron Gwen',
          postContent: 'Grinder!',
          numOfLikes: 268,
          imageUrl: 'assets/images/post8.jpg',
          profileImageUrl: 'assets/images/op8.jpg',
          date: 'November 12',
        ),
        PostCard(
          userName: 'Liza Mona',
          postContent: 'oh shiii.',
          numOfLikes: 61,
          imageUrl: 'assets/images/post9.jpg',
          profileImageUrl: 'assets/images/op9.jpg',
          date: 'November 8',
        ),
        PostCard(
          userName: 'Piolo Amarillo',
          postContent: 'Ako na ito!',
          numOfLikes: 129,
          imageUrl: 'assets/images/post10.jpg',
          profileImageUrl: 'assets/images/op10.jpg',
          date: 'November 5',
        ),
      ],
    );
  }
}
