import 'package:flutter/material.dart';

class PlaylistsContent extends StatelessWidget {
  const PlaylistsContent({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isLargeScreen = size.width > 600;
    final int crossAxisCount = isLargeScreen ? 
        (size.width > 1200 ? 4 : size.width > 800 ? 3 : 2) : 2;
    
    return GridView.count(
      crossAxisCount: crossAxisCount,
      padding: const EdgeInsets.all(16),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: isLargeScreen ? 0.9 : 1.1,
      children: [
        _buildPlaylistItem(
          title: 'Watch later',
          videoCount: '12 videos',
          thumbnail: 'https://picsum.photos/200/112?random=5',
        ),
        _buildPlaylistItem(
          title: 'Flutter Tutorials',
          videoCount: '8 videos',
          thumbnail: 'https://picsum.photos/200/112?random=6',
        ),
        _buildPlaylistItem(
          title: 'Music Videos',
          videoCount: '25 videos',
          thumbnail: 'https://picsum.photos/200/112?random=7',
        ),
        _buildPlaylistItem(
          title: 'Educational',
          videoCount: '15 videos',
          thumbnail: 'https://picsum.photos/200/112?random=8',
        ),
        _buildPlaylistItem(
          title: 'Tech Reviews',
          videoCount: '7 videos',
          thumbnail: 'https://picsum.photos/200/112?random=9',
        ),
        _buildPlaylistItem(
          title: 'Coding Challenges',
          videoCount: '10 videos',
          thumbnail: 'https://picsum.photos/200/112?random=10',
        ),
      ],
    );
  }

  Widget _buildPlaylistItem({
    required String title,
    required String videoCount,
    required String thumbnail,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                thumbnail,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Text(
                  videoCount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Colors.white,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}