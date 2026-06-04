import 'package:flutter/material.dart';
import 'package:music/components/library/top_section.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
              child: const LibraryTopSection(),
            ),
            const SizedBox(height: 12),
            
            // HORIZONTAL TOP FILTERS
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  _buildFilterChip("Playlists"),
                  _buildFilterChip("Artists"),
                  _buildFilterChip("Liked Songs"),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // COLORED LIKED SONGS ROW
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF450EFA), Color(0xFFBC87FF)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.favorite, color: Colors.white, size: 28),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Liked Songs",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Pin • 124 songs",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      
                      const SizedBox(height: 20),

                      // Filter and View Header Row
                      Row(
                        children: const [
                          Icon(Icons.sort, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text(
                            "Recent",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.grid_view, color: Colors.white, size: 20),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // ⬇️ MIXED LIBRARY ITEMS SECTION ⬇️
                      
                      // Playlist Example
                      _buildLibraryItem(
                        title: "My Favorite Playlist", 
                        subtitle: "Playlist • 20 songs", 
                        isArtist: false, 
                        iconData: Icons.music_note,
                      ),
                      const SizedBox(height: 20),
                      
                      // Artist Example (Circular Avatar)
                      _buildLibraryItem(
                        title: "Sanam", 
                        subtitle: "Artist", 
                        isArtist: true, 
                        iconData: Icons.person,
                      ),
                      const SizedBox(height: 20),
                      
                      // Playlist Example
                      _buildLibraryItem(
                        title: "Chill Vibes", 
                        subtitle: "Playlist • 15 songs", 
                        isArtist: false, 
                        iconData: Icons.playlist_play_rounded,
                      ),
                      const SizedBox(height: 20),
                      
                      // Artist Example (Circular Avatar)
                      _buildLibraryItem(
                        title: "Arijit Singh", 
                        subtitle: "Artist", 
                        isArtist: true, 
                        iconData: Icons.person,
                      ),
                      const SizedBox(height: 20),
                      
                      // Playlist Example
                      _buildLibraryItem(
                        title: "Workout Mix", 
                        subtitle: "Playlist • 30 songs", 
                        isArtist: false, 
                        iconData: Icons.fitness_center_rounded,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper builder widget to create uniform modern text capsule chips
  Widget _buildFilterChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF2A2A2A),
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        ),
        onPressed: () {},
        child: Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // Smart Layout Builder: Automatically changes container shapes based on item type
  Widget _buildLibraryItem({
    required String title, 
    required String subtitle, 
    required bool isArtist, 
    required IconData iconData,
  }) {
    return Row(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            // FIXED: Automatically makes it a perfect circle if it's an artist card!
            shape: isArtist ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: isArtist ? null : BorderRadius.circular(8),
          ),
          child: Icon(iconData, color: Colors.white, size: isArtist ? 28 : 30),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        )
      ],
    );
  }
}