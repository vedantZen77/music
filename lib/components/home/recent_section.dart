import 'package:flutter/material.dart';
import 'package:music/components/home/recent_card.dart';

class HomeRecent extends StatelessWidget {
  const HomeRecent({super.key});

  static const List<Map<String, String>> quickPlaylists = [
    {'title': 'Old', 'image': 'images/home/recent/Recent1.jpg'},
    {'title': 'Gym', 'image': 'images/home/recent/Recent2.jpg'},
    {'title': 'Hindi', 'image': 'images/home/recent/Recent3.jpg'},
    {'title': 'REAL MOONSHINE...', 'image': 'images/home/recent/Recent4.jpg'},
    {
      'title': 'Baarishein, Chai Aur Kishore',
      'image': 'images/home/recent/Recent5.jpg',
    },
    {
      'title': 'Roja (Original Motion Picture...)',
      'image': 'images/home/recent/Recent6.jpg',
    },
    {
      'title': 'Ep 87 | This Voice mad...',
      'image': 'images/home/recent/Recent7.jpg',
    },
    {'title': 'GLORY', 'image': 'images/home/recent/Recent8.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    // FIXED: Responsive dynamic breakpoint check added here to ensure 
    // it keeps a 2-column layout on compact screens (like phones)
    final double screenWidth = MediaQuery.of(context).size.width;
    final double dynamicMaxExtent = screenWidth < 600 ? (screenWidth / 2) - 4 : 400;

    // FIXED: Removed SingleChildScrollView to avoid scroll collision with home.dart
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Good afternoon',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          itemCount: quickPlaylists.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: dynamicMaxExtent, // FIXED: Using the responsive variable here
            mainAxisSpacing: 12, 
            crossAxisSpacing: 12, 
            mainAxisExtent: 56, 
          ),
          itemBuilder: (context, index) {
            return RecentCard(
              title: quickPlaylists[index]['title']!,
              imagePath: quickPlaylists[index]['image']!,
            );
          },
        ),
      ],
    );
  }
}