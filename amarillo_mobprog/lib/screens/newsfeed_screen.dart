import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

const String _owl =
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg';
const String _owl2 =
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg';
const String _asset = 'assets/images/YOUR_IMAGE.jpg';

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
          profileImageUrl: _asset,
        ),
        PostCard(
          userName: 'Frances Soriano',
          postContent: 'Merry Haysler!',
          numOfLikes: 200,
          imageUrl: _owl2,
          profileImageUrl: _owl,
          date: 'December 25',
        ),
        PostCard(
          userName: 'Hallee Burton',
          postContent: 'Nyay!',
          numOfLikes: 45,
          date: 'November 2',
        ),
        PostCard(
          userName: 'Jape',
          postContent: 'Sheeeeesh',
          numOfLikes: 312,
          imageUrl: _asset,
          profileImageUrl: _owl,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Emily Escasa',
          postContent: 'Ikaw naba si Mr. Right?',
          numOfLikes: 87,
          profileImageUrl: _owl,
          date: 'November 20',
        ),
        PostCard(
          userName: 'Juan Dela Cruz',
          postContent: 'Ang bakal na Krus!.',
          numOfLikes: 999,
          imageUrl: _owl2,
          profileImageUrl: _owl,
          date: 'November 18',
        ),
        PostCard(
          userName: 'Ana Kutis',
          postContent: 'Anyone up for a study group tonight?',
          numOfLikes: 23,
          profileImageUrl: _owl,
          date: 'November 15',
        ),
        PostCard(
          userName: 'Mark Aeron Gwen',
          postContent: 'Grinder!',
          numOfLikes: 268,
          imageUrl: _owl2,
          profileImageUrl: _owl,
          date: 'November 12',
        ),
        PostCard(
          userName: 'Liza Mona',
          postContent: 'oh shiii.',
          numOfLikes: 61,
          profileImageUrl: _owl,
          date: 'November 8',
        ),
        PostCard(
          userName: 'Piolo Amarillo',
          postContent: 'Ako na ito!',
          numOfLikes: 129,
          imageUrl: _owl2,
          profileImageUrl: _owl,
          date: 'November 5',
        ),
      ],
    );
  }
}
