import 'package:flutter/material.dart';

class FavoriteCard extends StatelessWidget {
  final String name;
  final String rating;
  final String imagePath;

  const FavoriteCard({
    super.key,
    required this.name,
    required this.rating,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
  width: 80,
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      CircleAvatar(
        radius: 34,
        backgroundImage: AssetImage(imagePath),
      ),
      const SizedBox(height: 6),
      Text(
        name,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        overflow: TextOverflow.ellipsis,
      ),
      Text(
        rating,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
        overflow: TextOverflow.ellipsis,
      ),
    ],
  ),
);

  }
}
