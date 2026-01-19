// widgets/shorts_card.dart
import 'package:flutter/material.dart';

import 'model/channel_model.dart';

class ShortsCard extends StatelessWidget {
  final Video video;
  final bool isSmall;

  const ShortsCard({Key? key, required this.video, this.isSmall = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              video.thumbnailUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.videocam_off, color: Colors.grey),
                );
              },
            ),
          ),
          Positioned(
            bottom: isSmall ? 4 : 8,
            left: isSmall ? 4 : 8,
            right: isSmall ? 4 : 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isSmall ? 12 : 14,
                    shadows: [
                      Shadow(
                        blurRadius: 4.0,
                        color: Colors.black.withOpacity(0.8),
                        offset: const Offset(1.0, 1.0),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${_formatViews(video.views)} views',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: isSmall ? 10 : 12,
                    shadows: [
                      Shadow(
                        blurRadius: 4.0,
                        color: Colors.black.withOpacity(0.8),
                        offset: const Offset(1.0, 1.0),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: isSmall ? 4 : 8,
            left: isSmall ? 4 : 8,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: isSmall ? 4 : 6,
                vertical: isSmall ? 1 : 2,
              ),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'SHORTS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isSmall ? 8 : 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatViews(int views) {
    if (views >= 1000000) {
      return '${(views / 1000000).toStringAsFixed(1)}M';
    } else if (views >= 1000) {
      return '${(views / 1000).toStringAsFixed(1)}K';
    }
    return views.toString();
  }
}