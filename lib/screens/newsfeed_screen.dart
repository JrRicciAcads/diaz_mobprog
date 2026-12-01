import 'package:flutter/material.dart';
import 'package:diaz_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> posts = [
      {
        'name': 'Alex Morgan',
        'content': 'Enjoying a peaceful morning.',
        'date': '2 hours ago',
        'likes': 10,
        'image': false,
      },
      {
        'name': 'Jordan Lee',
        'content': 'A little adventure makes the week better.',
        'date': 'Yesterday',
        'likes': 28,
        'image': true,
      },
      {
        'name': 'Taylor Kim',
        'content': 'Coffee and a good book.',
        'date': 'November 30, 2026',
        'likes': 14,
        'image': false,
      },
      {
        'name': 'Morgan Reed',
        'content': 'Fresh air, clear mind.',
        'date': 'November 29, 2026',
        'likes': 36,
        'image': true,
      },
      {
        'name': 'Casey Park',
        'content': 'Made something new today!',
        'date': 'November 28, 2026',
        'likes': 51,
        'image': false,
      },
      {
        'name': 'Riley Chen',
        'content': 'Weekend memories with friends.',
        'date': 'November 27, 2026',
        'likes': 73,
        'image': true,
      },
      {
        'name': 'Jamie Cruz',
        'content': 'One step at a time.',
        'date': 'November 26, 2026',
        'likes': 19,
        'image': false,
      },
      {
        'name': 'Avery Diaz',
        'content': 'Found a new favorite place.',
        'date': 'November 25, 2026',
        'likes': 42,
        'image': true,
      },
      {
        'name': 'Drew Santos',
        'content': 'Grateful for the little things.',
        'date': 'November 24, 2026',
        'likes': 32,
        'image': false,
      },
      {
        'name': 'Quinn Patel',
        'content': 'Wishing everyone a great day!',
        'date': 'November 23, 2026',
        'likes': 64,
        'image': true,
      },
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsfeedCard(
          userName: post['name'],
          postContent: post['content'],
          date: post['date'],
          numOfLikes: post['likes'],
          hasImage: post['image'],
        );
      },
    );
  }
}
