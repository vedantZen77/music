import 'package:flutter/material.dart';
import 'package:music/components/home/dailymix_section.dart';
import 'package:music/components/home/hit_section.dart';
import 'package:music/components/home/recent_section.dart';
import 'package:music/components/home/recomended_section.dart';
import 'package:music/components/home/top_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
              child: const HomeTopBar(),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    HomeRecent(),
                    SizedBox(height: 20),
                    RecomendedSection(),
                    SizedBox(height: 15),
                    HitSection(),
                    SizedBox(height: 15),
                    DailyMixSection(),
                    SizedBox(height: 15),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}