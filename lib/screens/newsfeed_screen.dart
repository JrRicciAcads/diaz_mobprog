import 'package:flutter/material.dart';
import 'package:diaz_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> posts = [
      {
        'name': 'Steve Rogers',
        'content': 'I can do this all day! #AvengersAssemble',
        'date': '2 hours ago',
        'likes': 10,
        'image': false,
      },
      {
        'name': 'Tony Stark',
        'content': 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
        'date': 'December 1, 2023',
        'likes': 3000,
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
