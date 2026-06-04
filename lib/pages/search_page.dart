import 'package:flutter/material.dart';
import 'package:music/components/search/search_bar.dart';
import 'package:music/components/search/startbrowse_section.dart';
import 'package:music/components/search/top_section.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body:SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
              child: const SearchTopBar(),
            ),
            const SizedBox(height: 20,),
            Expanded(
              child:SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    SearchInputBox(),
                    const SizedBox(height: 20,),
                    StartBrowseSection(),
                  ],
                ),
              ),
            )
          ],
          )
        )
    );
  }
}