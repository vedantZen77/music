import 'package:flutter/material.dart';
import 'home_components.dart';

class DailyMixSection extends StatelessWidget {
  const DailyMixSection({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Map<String, String>> items = [
      {
        "image": 'images/home/dailymix/DailyMix1.jpg',
        "title": 'Daily Mix 1',
      },
      {
        "image": 'images/home/dailymix/DailyMix2.jpg',
        "title": 'Daily Mix 2',
      },
      {
        "image": 'images/home/dailymix/DailyMix3.jpg',
        "title": 'Daily Mix 3',
      },
      {
        "image": 'images/home/dailymix/DailyMix4.jpg',
        "title": 'Daily Mix 4',
      },
      {
        "image": 'images/home/dailymix/DailyMix5.jpg',
        "title": 'Daily Mix 5',
      },
      {
        "image": 'images/home/dailymix/DailyMix6.jpg',
        "title": 'Daily Mix 6',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionHeader("Daily Mix"),
        const SizedBox(height: 5),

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