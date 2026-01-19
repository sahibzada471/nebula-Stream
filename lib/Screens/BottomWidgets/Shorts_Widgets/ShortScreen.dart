// import 'package:flutter/material.dart';

// class Shortscreen extends StatefulWidget {
//   const Shortscreen({super.key});

//   @override
//   State<Shortscreen> createState() => _ShortscreenState();
// }

// class _ShortscreenState extends State<Shortscreen> {
//   final PageController _pageController = PageController();
//   final TextEditingController _searchController = TextEditingController();
//   bool _isSearching = false;
//   List<Map<String, dynamic>> _filteredShorts = [];
  
//   // Generate 100+ unique shorts
//   final List<Map<String, dynamic>> _shorts = List.generate(120, (index) {
//     final creators = [
//       'Flutter Pro', 'Code Master', 'Widget Wizard', 'Dev Insights', 
//       'Design Pro', 'Debug Master', 'Tech Guru', 'Mobile Expert',
//       'UI Genius', 'Backend Boss', 'Full Stack', 'Cloud Master',
//       'AI Explorer', 'Data Scientist', 'Security Pro', 'Game Dev',
//       'VR Innovator', 'Blockchain Expert', 'IoT Specialist', 'Web Wizard'
//     ];
    
//     final topics = [
//       'Animation Tutorial', 'Coding Tips', 'Widget Magic', 'Development Secrets',
//       'Design Tips', 'Debugging Tricks', 'Tech Hacks', 'Mobile Tips',
//       'UI Secrets', 'Backend Tricks', 'Full Stack Guide', 'Cloud Solutions',
//       'AI Insights', 'Data Analysis', 'Security Tips', 'Game Development',
//       'VR Experiences', 'Blockchain Basics', 'IoT Projects', 'Web Development'
//     ];
    
//     final music = [
//       'Original Sound', 'Epic Coding Music', 'Magic Theme', 'Tech Beats',
//       'Design Vibes', 'Debugging Sounds', 'Programming Mix', 'Development Flow',
//       'UI Melodies', 'Backend Rhythms', 'Full Stack Beats', 'Cloud Harmony',
//       'AI Soundscape', 'Data Symphony', 'Security Notes', 'Game Soundtrack',
//       'VR Audio', 'Blockchain Beats', 'IoT Sounds', 'Web Waves'
//     ];
    
//     final emojis = ['🚀', '💻', '✨', '📱', '🎨', '🔧', '⚡', '📊', '🎯', '🔥'];
    
//     final creator = creators[index % creators.length];
//     final topic = topics[index % topics.length];
//     final musicTrack = music[index % music.length];
//     final emoji = emojis[index % emojis.length];
    
//     return {
//       'id': (index + 1).toString(),
//       'title': '$topic $emoji - Part ${(index % 10) + 1}',
//       'creator': creator,
//       'likes': '${(index + 1) * 12}K',
//       'comments': '${(index + 1) * 2}K',
//       'thumbnail': 'https://picsum.photos/360/640?random=${index + 100}',
//       'music': '$musicTrack - $creator',
//     };
//   });

//   @override
//   void initState() {
//     super.initState();
//     _filteredShorts = _shorts;
//   }

//   void _searchShorts(String query) {
//     setState(() {
//       if (query.isEmpty) {
//         _filteredShorts = _shorts;
//         _isSearching = false;
//       } else {
//         _isSearching = true;
//         _filteredShorts = _shorts.where((short) {
//           final title = short['title'].toString().toLowerCase();
//           final creator = short['creator'].toString().toLowerCase();
//           final music = short['music'].toString().toLowerCase();
//           final searchLower = query.toLowerCase();
          
//           return title.contains(searchLower) || 
//                  creator.contains(searchLower) || 
//                  music.contains(searchLower);
//         }).toList();
//       }
//     });
//   }

//   void _clearSearch() {
//     setState(() {
//       _searchController.clear();
//       _filteredShorts = _shorts;
//       _isSearching = false;
//     });
//   }

//   void _toggleSearch() {
//     setState(() {
//       if (_isSearching) {
//         _clearSearch();
//       } else {
//         _isSearching = true;
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           // Shorts Videos
//           PageView.builder(
//             controller: _pageController,
//             scrollDirection: Axis.vertical,
//             itemCount: _filteredShorts.length,
//             itemBuilder: (context, index) {
//               final short = _filteredShorts[index];
//               return _ShortVideoItem(short: short);
//             },
//           ),
          
//           // Top Bar
//           _buildTopBar(),
//         ],
//       ),
//     );
//   }

//   Widget _buildTopBar() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 16,
//       left: 0,
//       right: 0,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Row(
//           children: [
//             // Shorts Text or Search Field
//             if (!_isSearching)
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.white54),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.play_arrow, color: Colors.white, size: 16),
//                     SizedBox(width: 4),
//                     Text(
//                       'Shorts',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             else
//               Expanded(
//                 child: Container(
//                   height: 40,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[900],
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: TextField(
//                     controller: _searchController,
//                     onChanged: _searchShorts,
//                     style: const TextStyle(color: Colors.white),
//                     decoration: InputDecoration(
//                       hintText: 'Search shorts...',
//                       hintStyle: const TextStyle(color: Colors.grey),
//                       border: InputBorder.none,
//                       contentPadding: const EdgeInsets.symmetric(horizontal: 16),
//                       suffixIcon: IconButton(
//                         icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
//                         onPressed: _clearSearch,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
            
//             const Spacer(),
            
//             // Search/Cancel Icon
//             IconButton(
//               onPressed: _toggleSearch,
//               icon: Icon(
//                 _isSearching ? Icons.close : Icons.search,
//                 color: Colors.white,
//                 size: 28,
//               ),
//             ),
            
//             // More Options (only show when not searching)
//             if (!_isSearching)
//               IconButton(
//                 onPressed: () {},
//                 icon: const Icon(Icons.more_vert, color: Colors.white, size: 28),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Search Results Indicator
//   Widget _buildSearchResults() {
//     if (!_isSearching) return const SizedBox.shrink();
    
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 80,
//       left: 0,
//       right: 0,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         color: Colors.black.withOpacity(0.8),
//         child: Center(
//           child: Text(
//             '${_filteredShorts.length} shorts found',
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ShortVideoItem extends StatelessWidget {
//   final Map<String, dynamic> short;

//   const _ShortVideoItem({required this.short});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // Video Background with Play Button
//         Stack(
//           children: [
//             // Video Background
//             Container(
//               width: double.infinity,
//               height: double.infinity,
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: NetworkImage(short['thumbnail']),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
            
//             // Play Button Overlay
//             Positioned.fill(
//               child: Container(
//                 color: Colors.transparent,
//                 child: Center(
//                   child: Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.6),
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white, width: 2),
//                     ),
//                     child: const Icon(
//                       Icons.play_arrow,
//                       color: Colors.white,
//                       size: 40,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
            
//             // Gradient Overlay
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.black.withOpacity(0.3),
//                     Colors.transparent,
//                     Colors.transparent,
//                     Colors.black.withOpacity(0.5),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
        
//         // Content
//         Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Spacer(),
              
//               // Bottom Section
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   // Left Side - Video Info
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Creator Profile
//                         Row(
//                           children: [
//                             CircleAvatar(
//                               backgroundColor: Colors.grey[400],
//                               radius: 20,
//                               child: const Icon(Icons.person, color: Colors.white, size: 18),
//                             ),
//                             const SizedBox(width: 8),
//                             Text(
//                               short['creator'],
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.white),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Text(
//                                 'Subscribe',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 12),
//                         // Title
//                         Text(
//                           short['title'],
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         const SizedBox(height: 8),
//                         // Music
//                         Row(
//                           children: [
//                             const Icon(Icons.music_note, color: Colors.white, size: 16),
//                             const SizedBox(width: 4),
//                             Text(
//                               short['music'],
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   // Right Side - Action Buttons
//                   Column(
//                     children: [
//                       // Like Button
//                       _ActionButton(
//                         icon: Icons.thumb_up,
//                         count: short['likes'],
//                         onTap: () {},
//                       ),
//                       const SizedBox(height: 16),
//                       // Dislike Button
//                       _ActionButton(
//                         icon: Icons.thumb_down,
//                         count: '',
//                         onTap: () {},
//                       ),
//                       const SizedBox(height: 16),
//                       // Comment Button
//                       _ActionButton(
//                         icon: Icons.comment,
//                         count: short['comments'],
//                         onTap: () {},
//                       ),
//                       const SizedBox(height: 16),
//                       // Share Button
//                       _ActionButton(
//                         icon: Icons.share,
//                         count: 'Share',
//                         onTap: () {},
//                       ),
//                       const SizedBox(height: 16),
//                       // More Button
//                       Container(
//                         width: 48,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: Colors.white24,
//                           borderRadius: BorderRadius.circular(24),
//                         ),
//                         child: IconButton(
//                           onPressed: () {},
//                           icon: const Icon(Icons.more_horiz, color: Colors.white, size: 24),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _ActionButton extends StatelessWidget {
//   final IconData icon;
//   final String count;
//   final VoidCallback onTap;

//   const _ActionButton({
//     required this.icon,
//     required this.count,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             color: Colors.white24,
//             borderRadius: BorderRadius.circular(24),
//           ),
//           child: IconButton(
//             onPressed: onTap,
//             icon: Icon(icon, color: Colors.white, size: 24),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           count,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 12,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Shortscreen extends StatefulWidget {
  const Shortscreen({super.key});

  @override
  State<Shortscreen> createState() => _ShortscreenState();
}

class _ShortscreenState extends State<Shortscreen> {
  final PageController _pageController = PageController();
  bool _isSearching = false;
  List<Map<String, dynamic>> _filteredShorts = [];
  
  // YouTube Video IDs for Shorts - Real YouTube Shorts videos
  final List<String> youtubeVideoIds = [
    'jfKfPfyJRdk', // LoFi Girl (24/7 live stream)
    'eiNs0ny0KQc', // Coding music
    '5qap5aO4i9A', // Synthwave radio
    'kgx4WGK0oNU', // Jazz music
    '7NOSDKb0HlU', // Chillhop
    'DWcJFNfaw9c', // Focus music
    'MVPTGNGiI-4', // Study music
    'lTRiuFIWV54', // Relaxing music
    'Mc2Z9i0cCjE', // Piano music
    'kgx4WGK0oNU', // Ambient music
    'jfKfPfyJRdk', // LoFi Hip Hop
    '5qap5aO4i9A', // Synthwave
    '7NOSDKb0HlU', // Chill beats
    'eiNs0ny0KQc', // Programming music
    'DWcJFNfaw9c', // Concentration music
    'MVPTGNGiI-4', // Study lofi
    'lTRiuFIWV54', // Calm music
    'Mc2Z9i0cCjE', // Relax piano
  ];
  
  // Generate 100+ unique shorts with YouTube video IDs
  List<Map<String, dynamic>> get _shorts => List.generate(120, (index) {
    final creators = [
      'Flutter Pro', 'Code Master', 'Widget Wizard', 'Dev Insights', 
      'Design Pro', 'Debug Master', 'Tech Guru', 'Mobile Expert',
      'UI Genius', 'Backend Boss', 'Full Stack', 'Cloud Master',
      'AI Explorer', 'Data Scientist', 'Security Pro', 'Game Dev',
      'VR Innovator', 'Blockchain Expert', 'IoT Specialist', 'Web Wizard'
    ];
    
    final topics = [
      'Animation Tutorial', 'Coding Tips', 'Widget Magic', 'Development Secrets',
      'Design Tips', 'Debugging Tricks', 'Tech Hacks', 'Mobile Tips',
      'UI Secrets', 'Backend Tricks', 'Full Stack Guide', 'Cloud Solutions',
      'AI Insights', 'Data Analysis', 'Security Tips', 'Game Development',
      'VR Experiences', 'Blockchain Basics', 'IoT Projects', 'Web Development'
    ];
    
    final music = [
      'Original Sound', 'Epic Coding Music', 'Magic Theme', 'Tech Beats',
      'Design Vibes', 'Debugging Sounds', 'Programming Mix', 'Development Flow',
      'UI Melodies', 'Backend Rhythms', 'Full Stack Beats', 'Cloud Harmony',
      'AI Soundscape', 'Data Symphony', 'Security Notes', 'Game Soundtrack',
      'VR Audio', 'Blockchain Beats', 'IoT Sounds', 'Web Waves'
    ];
    
    final emojis = ['🚀', '💻', '✨', '📱', '🎨', '🔧', '⚡', '📊', '🎯', '🔥'];
    
    final creator = creators[index % creators.length];
    final topic = topics[index % topics.length];
    final musicTrack = music[index % music.length];
    final emoji = emojis[index % emojis.length];
    final videoId = youtubeVideoIds[index % youtubeVideoIds.length];
    
    return {
      'id': (index + 1).toString(),
      'title': '$topic $emoji - Part ${(index % 10) + 1}',
      'creator': creator,
      'likes': '${(index + 1) * 12}K',
      'comments': '${(index + 1) * 2}K',
      'thumbnail': 'https://i.ytimg.com/vi_webp/$videoId/maxresdefault.webp',
      'music': '$musicTrack - $creator',
      'videoId': videoId, // Add YouTube video ID
    };
  });

  @override
  void initState() {
    super.initState();
    _filteredShorts = _shorts;
  }

  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Shorts Videos
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: _filteredShorts.length,
            itemBuilder: (context, index) {
              final short = _filteredShorts[index];
              return _ShortVideoItem(short: short);
            },
          ),
          
          // Top Bar
          
          // Search Results Indicator
          _buildSearchResults(),
        ],
      ),
    );
  }

  // Search Results Indicator
  Widget _buildSearchResults() {
    if (!_isSearching) return const SizedBox.shrink();
    
    return Positioned(
      top: MediaQuery.of(context).padding.top + 80,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        color: Colors.black.withOpacity(0.8),
        child: Center(
          child: Text(
            '${_filteredShorts.length} shorts found',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _ShortVideoItem extends StatefulWidget {
  final Map<String, dynamic> short;

  const _ShortVideoItem({required this.short});

  @override
  __ShortVideoItemState createState() => __ShortVideoItemState();
}

class __ShortVideoItemState extends State<_ShortVideoItem> {
  late YoutubePlayerController _controller;
  bool _isPlaying = true;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.short['videoId'],
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        loop: true, // Shorts should loop
        enableCaption: true,
        captionLanguage: 'en',
        hideControls: true, // Hide YouTube controls
        controlsVisibleAtStart: false,
      ),
    )..addListener(() {
        if (mounted) {
          setState(() {
            _isPlaying = _controller.value.isPlaying;
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
      if (_isMuted) {
        _controller.mute();
      } else {
        _controller.unMute();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // YouTube Video Player
        Positioned.fill(
          child: GestureDetector(
            onTap: _togglePlayPause,
            child: YoutubePlayer(
              controller: _controller,
              aspectRatio: 9 / 16, // Vertical aspect ratio for shorts
              showVideoProgressIndicator: false,
              progressIndicatorColor: Colors.transparent,
              progressColors: const ProgressBarColors(
                playedColor: Colors.transparent,
                handleColor: Colors.transparent,
              ),
              onReady: () {
                // Player is ready
              },
            ),
          ),
        ),
        
        // Play/Pause Overlay
        if (!_isPlaying)
          Positioned.fill(
            child: GestureDetector(
              onTap: _togglePlayPause,
              child: Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
        
        // Content Overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.5),
                Colors.transparent,
                Colors.transparent,
                Colors.black.withOpacity(0.8),
              ],
              stops: const [0.0, 0.1, 0.7, 1.0],
            ),
          ),
        ),
        
        // Content
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              
              // Bottom Section
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Left Side - Video Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Creator Profile
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.grey[400],
                              radius: 20,
                              child: const Icon(Icons.person, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              widget.short['creator'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Subscribe',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Title
                        Text(
                          widget.short['title'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        // Music
                        Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: Colors.white),
                              ),
                              child: const Icon(Icons.music_note, color: Colors.white, size: 16),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                widget.short['music'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: Colors.white),
                              ),
                              child: const Icon(
                                Icons.play_arrow,
                                color: Colors.white,
                                size: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Right Side - Action Buttons
                  Column(
                    children: [
                      // Like Button
                      _ActionButton(
                        icon: Icons.thumb_up_outlined,
                        count: widget.short['likes'],
                        onTap: () {},
                      ),
                      const SizedBox(height: 16),
                      // Dislike Button
                      _ActionButton(
                        icon: Icons.thumb_down_outlined,
                        count: '',
                        onTap: () {},
                      ),
                      const SizedBox(height: 16),
                      // Comment Button
                      _ActionButton(
                        icon: Icons.comment_outlined,
                        count: widget.short['comments'],
                        onTap: () {
                          _showCommentsBottomSheet();
                        },
                      ),
                      const SizedBox(height: 16),
                      // Share Button
                      _ActionButton(
                        icon: Icons.share_outlined,
                        count: 'Share',
                        onTap: () {
                          _shareShort();
                        },
                      ),
                      const SizedBox(height: 16),
                      // Mute/Unmute Button
                      GestureDetector(
                        onTap: _toggleMute,
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(
                            _isMuted ? Icons.volume_off : Icons.volume_up,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // More Button
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {
                            _showShortOptions();
                          },
                          icon: const Icon(Icons.more_horiz, color: Colors.white, size: 24),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showCommentsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Drag handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[600],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              // Comments header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Text(
                      'Comments',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.short['comments'],
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Comment input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.grey[400],
                      radius: 18,
                      child: const Icon(Icons.person, color: Colors.white, size: 16),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Add a comment...',
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.grey[800],
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Comments list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return _buildCommentItem(index);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCommentItem(int index) {
    List<Map<String, dynamic>> comments = [
      {
        'name': 'John Doe',
        'time': '2 hours ago',
        'comment': 'This is amazing! Love the animations.',
        'likes': '2.5K',
        'replies': '45',
      },
      {
        'name': 'Sarah Smith',
        'time': '5 hours ago',
        'comment': 'Could you make a tutorial on this?',
        'likes': '1.8K',
        'replies': '23',
      },
      {
        'name': 'Mike Johnson',
        'time': '1 day ago',
        'comment': 'Best Flutter tutorial ever!',
        'likes': '3.2K',
        'replies': '89',
      },
    ];

    final comment = comments[index % comments.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[400],
            radius: 18,
            child: const Icon(Icons.person, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      comment['name'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      comment['time'],
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  comment['comment'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.thumb_up_outlined,
                        color: Colors.grey,
                        size: 16,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    Text(
                      comment['likes'],
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.thumb_down_outlined,
                        color: Colors.grey,
                        size: 16,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const Spacer(),
                    Text(
                      '${comment['replies']} replies',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _shareShort() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Share',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(Icons.copy, 'Copy link'),
                _buildShareOption(Icons.share, 'Share via'),
                _buildShareOption(Icons.message, 'Message'),
                _buildShareOption(Icons.mail, 'Mail'),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(Icons.facebook, 'Facebook'),
                _buildShareOption(Icons.chat, 'WhatsApp'),
                _buildShareOption(Icons.telegram, 'Telegram'),
                _buildShareOption(Icons.tiktok, 'Twitter'),
              ],
            ),
            const SizedBox(height: 30),
          ],
        );
      },
    );
  }

  Widget _buildShareOption(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey[800],
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 30,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  void _showShortOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            _buildShortOptionTile(Icons.not_interested, 'Not interested'),
            _buildShortOptionTile(Icons.block, "Don't recommend"),
            _buildShortOptionTile(Icons.flag, 'Report'),
            _buildShortOptionTile(Icons.download, 'Download'),
            _buildShortOptionTile(Icons.save, 'Save'),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _buildShortOptionTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      onTap: () => Navigator.pop(context),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String count;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          count,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}