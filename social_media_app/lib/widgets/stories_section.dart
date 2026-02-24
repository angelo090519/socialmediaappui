import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import 'story_item.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115,
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const SizedBox(width: 8),
            ...DummyData.stories.asMap().entries.map((entry) {
              return StoryItem(
                username: entry.value['username']!,
                imageUrl: entry.value['image']!,
                isMe: entry.key == 0,
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}