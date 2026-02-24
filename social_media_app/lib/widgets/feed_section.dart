import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import 'post_item.dart';

class FeedSection extends StatelessWidget {
  const FeedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: DummyData.posts.length,
      itemBuilder: (context, index) {
        return PostItem(postData: DummyData.posts[index]);
      },
    );
  }
}