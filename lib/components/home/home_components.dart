import 'package:flutter/material.dart';

// ----------------------------------------------------
// 1. SECTION HEADING WIDGET
// ----------------------------------------------------
Widget buildSectionHeader(String heading) {
  return Text(
    heading,
    style: const TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  );
}

// ----------------------------------------------------
// 2. SECTION SUBHEADING WIDGET
// ----------------------------------------------------
Widget buildSectionSubheading(String subheading) {
  return Text(
      subheading,
      style: TextStyle(
        color: Colors.grey[400],
        fontSize: 13,
      ),
    );
}

// ----------------------------------------------------
// 3. HORIZONTAL MEDIA CARD WIDGET
// ----------------------------------------------------
Widget buildMediaCard({
  required String imagePath,
  String? title,
  String? subtitle,
}) {
  return SizedBox(
    width: 150,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            imagePath,
            width: 150,
            height: 150,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 150,
                height: 150,
                color: Colors.grey[800],
                child: const Icon(Icons.music_note,
                    color: Colors.white54, size: 40),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        // Title (only if exists)
        if (title != null && title.isNotEmpty)
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),

        // Subtitle (only if exists)
        if (subtitle != null && subtitle.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 12,
              height: 1.2,
            ),
          ),
        ],
      ],
    ),
  );
}