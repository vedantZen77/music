import 'package:flutter/material.dart';
import 'package:music/pages/home_page.dart';
import 'package:music/pages/library_page.dart';
import 'package:music/pages/premium_page.dart';
import 'package:music/pages/search_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF1DB954),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF282828), // FIXED: Removed extra digit
          elevation: 0,
          indicatorColor: Colors.transparent,

          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: Color(0xFF1DB954), size: 28);
            }
            return const IconThemeData(color: Color(0xFFB3B3B3), size: 28);
          }), // FIXED: Cleaned up trailing brackets

          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: Colors.white, 
                fontSize: 12, 
                fontWeight: FontWeight.w600,
              );
            }
            return const TextStyle(
              color: Color(0xFFB3B3B3), 
              fontSize: 11,
            );
          }),
        ),
      ), // FIXED: Changed semicolon to a comma to keep MaterialApp running
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const SearchPage(),
    const LibraryPage(),
    const PremiumPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (selectedIndex) {
          setState(() {
            _currentIndex = selectedIndex;
          });
        },
        destinations: const [ // Added const for performance optimization
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: "Search",
          ),
          NavigationDestination(
            icon: Icon(Icons.library_music_outlined),
            selectedIcon: Icon(Icons.library_music),
            label: "Library",
          ),
          NavigationDestination(
            icon: Icon(Icons.money_outlined),
            selectedIcon: Icon(Icons.money),
            label: "Premium",
          )
        ],
      ),
    );
  }
}