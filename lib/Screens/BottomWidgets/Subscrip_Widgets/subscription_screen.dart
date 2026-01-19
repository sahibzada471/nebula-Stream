// screens/subscription_screen.dart
import 'package:flutter/material.dart';
import 'model/channel_model.dart';
import 'shorts_card.dart';
import 'video_card.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({Key? key}) : super(key: key);

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final List<Video> _videos = [];
  final List<Channel> _subscribedChannels = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    // Mock data - replace with your API calls
    final channels = [
      Channel(
        id: '1',
        name: 'Green T',
        thumbnailUrl: 'https://picsum.photos/100',
        isSubscribed: true,
      ),
      Channel(
        id: '2',
        name: 'ARY Digital',
        thumbnailUrl: 'https://picsum.photos/101',
        isSubscribed: true,
      ),
      Channel(
        id: '3',
        name: 'HAR PA',
        thumbnailUrl: 'https://picsum.photos/102',
        isSubscribed: true,
      ),
      Channel(
        id: '4',
        name: 'HBA Series',
        thumbnailUrl: 'https://picsum.photos/103',
        isSubscribed: true,
      ),
      Channel(
        id: '5',
        name: 'WsCut',
        thumbnailUrl: 'https://picsum.photos/104',
        isSubscribed: true,
      ),
    ];

    final videos = [
      Video(
        id: '1',
        title: 'Flutter Tutorial for Beginners',
        channelId: '1',
        thumbnailUrl: 'https://picsum.photos/300/200',
        duration: '15:30',
        views: 15420,
        uploadDate: DateTime.now().subtract(const Duration(days: 2)),
        isShort: false,
      ),
      Video(
        id: '2',
        title: 'Do do 47 #shorts #shortvideo',
        channelId: '2',
        thumbnailUrl: 'https://picsum.photos/300/400',
        duration: '0:47',
        views: 53000,
        uploadDate: DateTime.now().subtract(const Duration(hours: 5)),
        isShort: true,
      ),
      Video(
        id: '3',
        title: 'monkey 💹',
        channelId: '3',
        thumbnailUrl: 'https://picsum.photos/300/400',
        duration: '0:59',
        views: 59000,
        uploadDate: DateTime.now().subtract(const Duration(hours: 3)),
        isShort: true,
      ),
      Video(
        id: '4',
        title: 'Advanced Dart Programming',
        channelId: '4',
        thumbnailUrl: 'https://picsum.photos/300/200',
        duration: '22:15',
        views: 8920,
        uploadDate: DateTime.now().subtract(const Duration(days: 1)),
        isShort: false,
      ),
    ];

    setState(() {
      _subscribedChannels.addAll(channels);
      _videos.addAll(videos.where((video) {
        final channel = channels.firstWhere(
          (channel) => channel.id == video.channelId,
          orElse: () => Channel(
            id: '',
            name: '',
            thumbnailUrl: '',
            isSubscribed: false,
          ),
        );
        return channel.isSubscribed;
      }));
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    if (_videos.isEmpty) {
      return const Center(
        child: Text(
          'No videos from subscribed channels',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        
        // Responsive grid configuration
        final crossAxisCount = _getCrossAxisCount(screenWidth);
        final childAspectRatio = _getChildAspectRatio(screenWidth);
        final channelAvatarSize = _getChannelAvatarSize(screenWidth);
        final channelFontSize = _getChannelFontSize(screenWidth);

        return CustomScrollView(
          slivers: [
            // Subscribed channels horizontal list
            SliverToBoxAdapter(
              child: _buildSubscribedChannels(
                avatarSize: channelAvatarSize,
                fontSize: channelFontSize,
              ),
            ),
            
            // Videos grid
            SliverPadding(
              padding: EdgeInsets.all(_getGridPadding(screenWidth)),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: _getGridSpacing(screenWidth),
                  mainAxisSpacing: _getGridSpacing(screenWidth),
                  childAspectRatio: childAspectRatio,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final video = _videos[index];
                    if (video.isShort) {
                      return ShortsCard(
                        video: video,
                        isSmall: crossAxisCount > 2,
                      );
                    } else {
                      return VideoCard(
                        video: video,
                        isSmall: crossAxisCount > 2,
                      );
                    }
                  },
                  childCount: _videos.length,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Responsive calculation methods
  int _getCrossAxisCount(double screenWidth) {
    if (screenWidth > 1200) return 4; // Large desktop
    if (screenWidth > 800) return 3;  // Tablet landscape/small desktop
    if (screenWidth > 600) return 2;  // Tablet portrait
    return 2; // Mobile
  }

  double _getChildAspectRatio(double screenWidth) {
    if (screenWidth > 1200) return 0.75; // Wider cards on large screens
    if (screenWidth > 800) return 0.8;
    if (screenWidth > 600) return 0.85;
    return 0.9; // Taller cards on mobile
  }

  double _getGridSpacing(double screenWidth) {
    if (screenWidth > 1200) return 12.0;
    if (screenWidth > 800) return 10.0;
    if (screenWidth > 600) return 8.0;
    return 6.0;
  }

  double _getGridPadding(double screenWidth) {
    if (screenWidth > 1200) return 16.0;
    if (screenWidth > 800) return 12.0;
    if (screenWidth > 600) return 8.0;
    return 4.0;
  }

  double _getChannelAvatarSize(double screenWidth) {
    if (screenWidth > 1200) return 32.0;
    if (screenWidth > 800) return 28.0;
    if (screenWidth > 600) return 26.0;
    return 24.0;
  }

  double _getChannelFontSize(double screenWidth) {
    if (screenWidth > 1200) return 14.0;
    if (screenWidth > 800) return 13.0;
    if (screenWidth > 600) return 12.0;
    return 11.0;
  }

  Widget _buildSubscribedChannels({
    required double avatarSize,
    required double fontSize,
  }) {
    return Container(
      height: avatarSize * 2 + 24, // Dynamic height based on avatar size
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: _getGridPadding(MediaQuery.of(context).size.width)),
        itemCount: _subscribedChannels.length,
        itemBuilder: (context, index) {
          final channel = _subscribedChannels[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: avatarSize * 0.3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: avatarSize,
                  backgroundImage: NetworkImage(channel.thumbnailUrl),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: avatarSize * 2.5, // Constrain text width
                  child: Text(
                    channel.name,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}