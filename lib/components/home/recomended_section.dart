import 'package:flutter/material.dart';
import 'home_components.dart';

class RecomendedSection extends StatelessWidget {
  const RecomendedSection({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Map<String, String>> items = [
      {
        "image": 'images/home/recomend/Recomend1.jpg',
        "title": 'Taras (From "Munjya")',
        "subtitle": 'Sachin-Jigar',
      },
      {
        "image": 'images/home/recomend/Recomend2.jpg',
        "title": 'Laal Pari',
        "subtitle": 'Yo Yo Honey Singh',
      },
      {
        "image": 'images/home/recomend/Recomend3.jpg',
        "title": 'Hate Story 3',
        "subtitle": 'Various Artists',
      },
      {
        "image": 'images/home/recomend/Recomend4.jpg',
        "title": 'Khiladi 786',
        "subtitle": 'Himesh Reshammiya',
      },
      {
        "image": 'images/home/recomend/Recomend5.jpg',
        "title": 'Gal Sun',
        "subtitle": 'Sabat Batin',
      },
      {
        "image": 'images/home/recomend/Recomend6.jpg',
        "title": 'Udta Punjab',
        "subtitle": 'Amit Trivedi',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionSubheading("Inspired by your recent activity"),
        buildSectionHeader("Recommended for today"),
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