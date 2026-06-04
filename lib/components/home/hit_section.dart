import 'package:flutter/material.dart';
import 'home_components.dart';

class HitSection extends StatelessWidget {
  const HitSection({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Map<String, String>> items = [
      {
        "image": 'images/home/hit/Hit1.jpg',
        "subtitle": 'BTS,Micahel Jackson,Shashwat Sachdev',
      },
      {
        "image": 'images/home/hit/Hit2.jpg',
        "subtitle": 'Pritam,Shashwat,Sachin-Jigar',
      },
      {
        "image": 'images/home/hit/Hit3.jpg',
        "subtitle": 'Shashwat Sachdev,Arijit Singh,Anirudh Ravichander',
      },
      {
        "image": 'images/home/hit/Hit4.jpg',
        "subtitle": 'Sanju Rathod,vaishali Samant',
      },
      {
        "image": 'images/home/hit/Hit5.jpg',
        "title": 'Gal Sun',
        "subtitle": 'Pritam,Shashwat Sachdev,Sachin-Jigar',
      },
      {
        "image": 'images/home/hit/Hit6.jpg',
        "title": 'Udta Punjab',
        "subtitle": 'Karan Aujla,Faheem',
      },
      {
        "image": 'images/home/hit/Hit7.jpg',
        "title": 'Udta Punjab',
        "subtitle": 'Arijit Singh,Anirudh Ravichander',
      },
      {
        "image": 'images/home/hit/Hit8.jpg',
        "title": 'Udta Punjab',
        "subtitle": 'Aditya Rikhari,Banarjee',
      },
      {
        "image": 'images/home/hit/Hit9.jpg',
        "title": 'Udta Punjab',
        "subtitle": 'Diljit Dosanjh,Sharry Mann,Karan Aujla',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionHeader("Today's Biggest Hits"),
        const SizedBox(height: 15),

        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.zero,
            itemCount: items.length,

            separatorBuilder: (_, __) => const SizedBox(width: 12),

            itemBuilder: (context, index) {
              final item = items[index];

              return buildMediaCard(
                imagePath: item["image"]!,
                title: item["title"],
                subtitle: item["subtitle"],
              );
            },
          ),
        ),
      ],
    );
  }
}