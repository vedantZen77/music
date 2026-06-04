import 'package:flutter/material.dart';
import 'package:music/components/search/animatedcard_component.dart';

class StartBrowseSection extends StatelessWidget {
  const StartBrowseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> sb = [
      'Podcasts', 'Made For You', 'New Releases', 'Hindi', 
    ];

     final List<String> ba = [ 
      'Punjabi', 'Bollywood', 'Pop', 'Rock', 'Charts', 
      'Live Events', 'Indie', 'Trending Now'
    ];

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Start Browsing",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              itemCount: sb.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 100,
              ),
              itemBuilder: (context, index) {
                return AnimatedBrowseCard(
                  title: sb[index],
                  colorFamily: index,
                );
              },
            ),
            const SizedBox(height: 40),
            const Text(
              "Browse All",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              itemCount: ba.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 100,
              ),
              itemBuilder: (context, index) {
                return AnimatedBrowseCard(
                  title: ba[index],
                  colorFamily: index,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}