import 'package:flutter/material.dart';

class PostItem extends StatelessWidget {
  final Map<String, String> postData;

  const PostItem({super.key, required this.postData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(postData['userImage']!),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  postData['username']!,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_horiz, size: 20),
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
        AspectRatio(
          aspectRatio: 1,
          child: Image.network(
            postData['postImage']!,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.favorite_border, size: 26),
                  const SizedBox(width: 16),
                  const Icon(Icons.chat_bubble_outline, size: 24),
                  const SizedBox(width: 16),
                  const Icon(Icons.send_outlined, size: 24),
                  const Spacer(),
                  const Icon(Icons.bookmark_border, size: 26),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '${postData['likes']} likes',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  children: [
                    TextSpan(
                      text: '${postData['username']} ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: postData['caption']),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'View all comments',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                postData['time']!.toUpperCase(),
                style: const TextStyle(color: Colors.grey, fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}