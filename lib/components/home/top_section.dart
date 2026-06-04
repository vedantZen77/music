import 'package:flutter/material.dart';

class HomeTopBar extends StatefulWidget {
  const HomeTopBar({super.key});

  @override
  State<HomeTopBar> createState() => _HomeTopBarState();
}

class _HomeTopBarState extends State<HomeTopBar> {
  int _selectedButtonIndex = -1;

  final List<String> _buttonLabels = ['All', 'Music', 'Podcasts'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
          child: CircleAvatar(
            backgroundColor: Colors.purple[400],
            child: Text(
              '3',
              style: TextStyle(
                color: const Color.fromARGB(255, 116, 26, 19),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        title: Row(
          spacing: 8,
          children:List.generate(_buttonLabels.length, (index){
            final _isSelected = _selectedButtonIndex == index;
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap:(){
                setState(() {
                  _selectedButtonIndex = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  // Turns Spotify Green when clicked, otherwise stays transparent/grey
                  color: _isSelected ? const Color(0xFF1DB954) : const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(20), // Matches Spotify pill-button look
                ),
                child: Text(
                  _buttonLabels[index],
                  style: TextStyle(
                    // Swaps text color to black when background is green for readability
                    color: _isSelected ? Colors.black : Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          })
        ),
      ),
    );
  }
}
