import 'package:flutter/material.dart';

class RecentCard extends StatefulWidget {
  final String title;
  final String imagePath;

  const RecentCard({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  State<RecentCard> createState() => _RecentCardState();
}

class _RecentCardState extends State<RecentCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(6),
      child: MouseRegion(
        // FIXED: Moved MouseRegion inside InkWell so pointer data flows cleanly
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: Container(
          height: 56, // FIXED: Explicit height matches the image to guarantee a perfect vertical center
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(6),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center, // Vertically centers items in the row
            children: [
              // FIXED: Added Padding to shift the image slightly away from the left border
              Padding(
                padding: const EdgeInsets.only(left: 8.0), 
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4), // Subtle rounding to look premium
                  child: Image.asset(
                    widget.imagePath,
                    width: 44,  // Slightly downscaled from 56 so the padded image fits perfectly
                    height: 44,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 44,
                        height: 44,
                        color: Colors.grey[800],
                        child: const Icon(Icons.music_note, color: Colors.white54, size: 20),
                      );
                    },
                  ),
                ),
              ),
              
              const SizedBox(width: 12),

              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center, // Vertically centers text and play button
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1.2, // Prevents text from riding high
                        ),
                      ),
                    ),
                    AnimatedOpacity(
                      opacity: _isHovered ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 12.0, left: 4.0),
                        child: Container(
                          height: 32,
                          width: 32,
                          decoration: const BoxDecoration(
                            color: Color(0xFF1DB954),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}