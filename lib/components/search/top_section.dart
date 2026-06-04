import 'package:flutter/material.dart';

class SearchTopBar extends StatelessWidget {
  const SearchTopBar({super.key});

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
            backgroundColor: Colors.purple,
            child: Text(
              '3',
              style: TextStyle(
                color: Color.fromARGB(255, 116, 26, 19),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        title: Text(
          'Search',
          style:TextStyle(
            color:Colors.white,
            fontSize:30,
            fontWeight: FontWeight.bold,
          )
        ),
        actions: [
          IconButton(icon: Icon(Icons.camera_alt,size:35),onPressed:(){},)
        ],
      ), // your screen content
    );
  }
}