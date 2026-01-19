// import 'package:flutter/material.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// // Video Player Screen
// class VideoPlayerScreen extends StatefulWidget {
//   final String videoId;
//   final String videoTitle;
//   final String channelName;

//   const VideoPlayerScreen({
//     super.key,
//     required this.videoId,
//     required this.videoTitle,
//     required this.channelName,
//   });

//   @override
//   State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
// }

// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   late YoutubePlayerController _controller;
//   bool _isPlayerReady = false;
//   bool _muted = false;

//   @override
//   void initState() {
//     super.initState();

//     // Initialize Controller (UPDATED)
//     _controller = YoutubePlayerController(
//       initialVideoId: widget.videoId,
//       flags: const YoutubePlayerFlags(
//         autoPlay: true,
//         mute: false,
//         enableCaption: true,
//         captionLanguage: 'en',
//         disableDragSeek: false,
//         loop: false,
//         isLive: false,
//         forceHD: false,
//         hideControls: false,
//         hideThumbnail: false,
//       ),
//     )..addListener(_listener);
//   }

//   void _listener() {
//     if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {}
//   }

//   @override
//   void dispose() {
//     _controller.removeListener(_listener);
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // YOUTUBE PLAYER — FULLY UPDATED
//             YoutubePlayer(
//               controller: _controller,
//               showVideoProgressIndicator: true,
//               progressIndicatorColor: Colors.red,
//               progressColors: const ProgressBarColors(
//                 playedColor: Colors.red,
//                 handleColor: Colors.red,
//                 backgroundColor: Colors.grey,
//                 bufferedColor: Colors.grey,
//               ),
//               onReady: () {
//                 _isPlayerReady = true;
//               },
//               onEnded: (data) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Video ended'),
//                     backgroundColor: Colors.red,
//                   ),
//                 );
//               },
//             ),

//             // VIDEO DETAILS
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         widget.videoTitle,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 8),

//                       Row(
//                         children: [
//                           Container(
//                             width: 40,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.grey[800],
//                             ),
//                             child: const Icon(Icons.person, color: Colors.white),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   widget.channelName,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 Text(
//                                   '5.2M subscribers',
//                                   style: TextStyle(
//                                     color: Colors.grey[400],
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           ElevatedButton(
//                             onPressed: () {},
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.white,
//                               foregroundColor: Colors.black,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 6,
//                               ),
//                             ),
//                             child: const Text('Subscribe'),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 16),

//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(Icons.thumb_up_outlined,
//                                     color: Colors.white),
//                               ),
//                               const Text('245K',
//                                   style: TextStyle(color: Colors.grey)),
//                               const SizedBox(width: 8),
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(Icons.thumb_down_outlined,
//                                     color: Colors.white),
//                               ),
//                               const SizedBox(width: 8),
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(Icons.share_outlined,
//                                     color: Colors.white),
//                               ),
//                               const SizedBox(width: 8),
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(Icons.download_outlined,
//                                     color: Colors.white),
//                               ),
//                             ],
//                           ),
//                           IconButton(
//                             onPressed: () {},
//                             icon: const Icon(Icons.playlist_add,
//                                 color: Colors.white),
//                           ),
//                         ],
//                       ),

//                       // PLAYER CONTROLS
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 if (_controller.value.isPlaying) {
//                                   _controller.pause();
//                                 } else {
//                                   _controller.play();
//                                 }
//                               });
//                             },
//                             icon: Icon(
//                               _controller.value.isPlaying
//                                   ? Icons.pause
//                                   : Icons.play_arrow,
//                               color: Colors.white,
//                               size: 30,
//                             ),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 _muted = !_muted;
//                                 _controller.mute();
//                               });
//                             },
//                             icon: Icon(
//                               _muted ? Icons.volume_off : Icons.volume_up,
//                               color: Colors.white,
//                               size: 30,
//                             ),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               _controller.seekTo(
//                                 Duration(
//                                   seconds:
//                                       _controller.value.position.inSeconds + 10,
//                                 ),
//                               );
//                             },
//                             icon: const Icon(Icons.forward_10,
//                                 color: Colors.white, size: 30),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               _controller.seekTo(
//                                 Duration(
//                                   seconds:
//                                       _controller.value.position.inSeconds - 10,
//                                 ),
//                               );
//                             },
//                             icon: const Icon(Icons.replay_10,
//                                 color: Colors.white, size: 30),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               _controller.toggleFullScreenMode();
//                             },
//                             icon: const Icon(Icons.fullscreen,
//                                 color: Colors.white, size: 30),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 16),

//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[900],
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Text(
//                                   '245K views • 3 days ago',
//                                   style: TextStyle(
//                                     color: Colors.grey[400],
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const Spacer(),
//                                 const Text(
//                                   'Show more',
//                                   style: TextStyle(
//                                     color: Colors.grey,
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
//                             const Text(
//                               'Learn how to build beautiful Flutter apps with this comprehensive tutorial.',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 16),

//                       const Text(
//                         'Comments • 1,245',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),

//                       const SizedBox(height: 12),

//                       Row(
//                         children: [
//                           Container(
//                             width: 36,
//                             height: 36,
//                             decoration: const BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.grey,
//                             ),
//                             child: const Icon(Icons.person,
//                                 color: Colors.white, size: 20),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: TextField(
//                               decoration: InputDecoration(
//                                 hintText: 'Add a comment...',
//                                 hintStyle: TextStyle(color: Colors.grey[600]),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(20),
//                                   borderSide: BorderSide.none,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.grey[900],
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 12,
//                                 ),
//                               ),
//                               style: const TextStyle(color: Colors.white),
//                             ),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 16),

//                       _buildComment(
//                         'John Doe',
//                         '2 days ago',
//                         'Great tutorial! Learned so much.',
//                         '245',
//                       ),
//                       _buildComment(
//                         'Sarah Smith',
//                         '1 day ago',
//                         'Make a tutorial about Riverpod.',
//                         '189',
//                       ),
//                       _buildComment(
//                         'Mike Johnson',
//                         '3 hours ago',
//                         'Best Flutter tutorial!',
//                         '456',
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildComment(
//       String name, String time, String comment, String likes) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 36,
//             height: 36,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.grey,
//             ),
//             child:
//                 const Icon(Icons.person, color: Colors.white, size: 20),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   time,
//                   style:
//                       TextStyle(color: Colors.grey[400], fontSize: 12),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   comment,
//                   style: const TextStyle(color: Colors.white),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     IconButton(
//                       onPressed: () {},
//                       icon: const Icon(Icons.thumb_up_outlined,
//                           color: Colors.grey, size: 16),
//                     ),
//                     Text(likes,
//                         style: TextStyle(color: Colors.grey[400])),
//                     const SizedBox(width: 16),
//                     IconButton(
//                       onPressed: () {},
//                       icon: const Icon(Icons.thumb_down_outlined,
//                           color: Colors.grey, size: 16),
//                     ),
//                     const Spacer(),
//                     Text(
//                       'REPLY',
//                       style: TextStyle(
//                         color: Colors.grey[400],
//                         fontWeight: FontWeight.bold,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




// import 'package:flutter/material.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// // Video Player Screen
// class VideoPlayerScreen extends StatefulWidget {
//   final String videoId;
//   final String videoTitle;
//   final String channelName;

//   const VideoPlayerScreen({
//     super.key,
//     required this.videoId,
//     required this.videoTitle,
//     required this.channelName,
//   });

//   @override
//   State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
// }

// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   late YoutubePlayerController _controller;
//   bool _isPlayerReady = false;
//   bool _muted = false;
//   bool _isSubscribed = false;
//   bool _isLiked = false;
//   bool _isDisliked = false;
//   bool _isSaved = false;
//   int _likeCount = 245000;
//   int _dislikeCount = 3200;

//   @override
//   void initState() {
//     super.initState();

//     _controller = YoutubePlayerController(
//       initialVideoId: widget.videoId,
//       flags: const YoutubePlayerFlags(
//         autoPlay: true,
//         mute: false,
//         enableCaption: true,
//         captionLanguage: 'en',
//         disableDragSeek: false,
//         loop: false,
//         isLive: false,
//         forceHD: false,
//         hideControls: false,
//         hideThumbnail: false,
//         showLiveFullscreenButton: false,
//         controlsVisibleAtStart: true,
//       ),
//     )..addListener(_listener);
//   }

//   void _listener() {
//     if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {}
//   }

//   @override
//   void dispose() {
//     _controller.removeListener(_listener);
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // YOUTUBE PLAYER
//             YoutubePlayer(
//               controller: _controller,
//               showVideoProgressIndicator: true,
//               progressIndicatorColor: Colors.red,
//               progressColors: const ProgressBarColors(
//                 playedColor: Colors.red,
//                 handleColor: Colors.red,
//                 backgroundColor: Colors.grey,
//                 bufferedColor: Colors.grey,
//               ),
//               onReady: () {
//                 _isPlayerReady = true;
//               },
//               onEnded: (data) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Video ended'),
//                     backgroundColor: Colors.red,
//                   ),
//                 );
//               },
//             ),

//             // VIDEO DETAILS
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // Video Title
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       color: Colors.black,
//                       child: Text(
//                         widget.videoTitle,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),

//                     // Channel Info and Subscribe
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       color: Colors.grey[900],
//                       child: Row(
//                         children: [
//                           CircleAvatar(
//                             radius: 20,
//                             backgroundColor: Colors.grey[800],
//                             child: const Icon(
//                               Icons.person,
//                               color: Colors.white,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   widget.channelName,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 Text(
//                                   '5.2M subscribers',
//                                   style: TextStyle(
//                                     color: Colors.grey[400],
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 _isSubscribed = !_isSubscribed;
//                               });
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 8,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: _isSubscribed
//                                     ? Colors.grey[700]
//                                     : Colors.white,
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Text(
//                                 _isSubscribed ? 'SUBSCRIBED' : 'SUBSCRIBE',
//                                 style: TextStyle(
//                                   color: _isSubscribed
//                                       ? Colors.white
//                                       : Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           const Icon(
//                             Icons.notifications_none,
//                             color: Colors.white,
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Action Buttons Row (Like, Dislike, Share, Download, Clip, Save)
//                     Container(
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       color: Colors.black,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           // Like Button
//                           _buildActionButton(
//                             icon: Icon(
//                               _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
//                               color: _isLiked ? Colors.blue : Colors.white,
//                             ),
//                             label: _formatNumber(_likeCount),
//                             onTap: () {
//                               setState(() {
//                                 if (_isLiked) {
//                                   _likeCount--;
//                                 } else {
//                                   _likeCount++;
//                                   if (_isDisliked) {
//                                     _isDisliked = false;
//                                     _dislikeCount--;
//                                   }
//                                 }
//                                 _isLiked = !_isLiked;
//                               });
//                             },
//                           ),

//                           // Dislike Button
//                           _buildActionButton(
//                             icon: Icon(
//                               _isDisliked ? Icons.thumb_down : Icons.thumb_down_alt_outlined,
//                               color: _isDisliked ? Colors.blue : Colors.white,
//                             ),
//                             label: _formatNumber(_dislikeCount),
//                             onTap: () {
//                               setState(() {
//                                 if (_isDisliked) {
//                                   _dislikeCount--;
//                                 } else {
//                                   _dislikeCount++;
//                                   if (_isLiked) {
//                                     _isLiked = false;
//                                     _likeCount--;
//                                   }
//                                 }
//                                 _isDisliked = !_isDisliked;
//                               });
//                             },
//                           ),

//                           // Share Button
//                           _buildActionButton(
//                             icon: const Icon(Icons.share_outlined, color: Colors.white),
//                             label: 'Share',
//                             onTap: () {
//                               _showShareOptions(context);
//                             },
//                           ),

//                           // Download Button
//                           _buildActionButton(
//                             icon: const Icon(Icons.download_outlined, color: Colors.white),
//                             label: 'Download',
//                             onTap: () {
//                               _showDownloadOptions(context);
//                             },
//                           ),

//                           // Clip Button
//                           _buildActionButton(
//                             icon: const Icon(Icons.cut_outlined, color: Colors.white),
//                             label: 'Clip',
//                             onTap: () {
//                               _showClipDialog(context);
//                             },
//                           ),

//                           // Save Button
//                           _buildActionButton(
//                             icon: Icon(
//                               _isSaved ? Icons.playlist_add_check : Icons.playlist_add,
//                               color: _isSaved ? Colors.blue : Colors.white,
//                             ),
//                             label: 'Save',
//                             onTap: () {
//                               _showSaveOptions(context);
//                             },
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Video Description
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       color: Colors.black,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Text(
//                                 '245K views • 3 days ago',
//                                 style: TextStyle(
//                                   color: Colors.grey[400],
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const Spacer(),
//                               const Text(
//                                 'Show more',
//                                 style: TextStyle(
//                                   color: Colors.blue,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 12),
//                           const Text(
//                             'Learn how to build beautiful Flutter apps with this comprehensive tutorial. '
//                             'We cover everything from basic widgets to advanced state management techniques.',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 14,
//                             ),
//                             maxLines: 3,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           const SizedBox(height: 12),
//                           Text(
//                             '#Flutter #Dart #MobileDevelopment',
//                             style: TextStyle(
//                               color: Colors.blue[300],
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Comments Section
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       color: Colors.grey[900],
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Comments Header
//                           Row(
//                             children: [
//                               const Text(
//                                 '1,245 Comments',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const Spacer(),
//                               IconButton(
//                                 onPressed: () {},
//                                 icon: const Icon(
//                                   Icons.sort,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               const Text(
//                                 'Sort by',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           // Add Comment
//                           const SizedBox(height: 16),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               CircleAvatar(
//                                 radius: 18,
//                                 backgroundColor: Colors.grey[800],
//                                 child: const Icon(
//                                   Icons.person,
//                                   color: Colors.white,
//                                   size: 20,
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: TextField(
//                                   decoration: InputDecoration(
//                                     hintText: 'Add a comment...',
//                                     hintStyle: TextStyle(
//                                       color: Colors.grey[600],
//                                     ),
//                                     border: const UnderlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                     enabledBorder: const UnderlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                     focusedBorder: const UnderlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                   style: const TextStyle(color: Colors.white),
//                                   cursorColor: Colors.white,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           // Comments List
//                           const SizedBox(height: 24),
//                           _buildComment(
//                             name: 'John Doe',
//                             time: '2 days ago',
//                             comment:
//                                 'Great tutorial! The explanation was very clear and easy to follow. Looking forward to more videos like this!',
//                             likes: '2.4K',
//                             replies: '45',
//                             isLiked: true,
//                             profileColor: Colors.blue,
//                           ),
//                           _buildComment(
//                             name: 'Sarah Smith',
//                             time: '1 day ago',
//                             comment: 'Please make a tutorial about Riverpod and state management.',
//                             likes: '1.2K',
//                             replies: '12',
//                             isLiked: false,
//                             profileColor: Colors.pink,
//                           ),
//                           _buildComment(
//                             name: 'Mike Johnson',
//                             time: '3 hours ago',
//                             comment: 'This is the best Flutter tutorial I\'ve ever watched! The production quality is amazing.',
//                             likes: '456',
//                             replies: '8',
//                             isLiked: true,
//                             profileColor: Colors.green,
//                           ),
//                           _buildComment(
//                             name: 'Tech Guru',
//                             time: 'Just now',
//                             comment: 'Thanks for sharing! Can you cover Firebase integration in the next video?',
//                             likes: '23',
//                             replies: '0',
//                             isLiked: false,
//                             profileColor: Colors.orange,
//                           ),

//                           // View more comments
//                           const SizedBox(height: 16),
//                           Center(
//                             child: TextButton(
//                               onPressed: () {
//                                 // Navigate to full comments screen
//                               },
//                               child: const Text(
//                                 'View 1,241 more comments',
//                                 style: TextStyle(
//                                   color: Colors.blue,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Suggested Videos
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       color: Colors.black,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Up next',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                           _buildSuggestedVideo(
//                             thumbnail: 'https://via.placeholder.com/120x68',
//                             title: 'Flutter State Management - Complete Guide',
//                             channel: 'Flutter Dev',
//                             views: '125K views',
//                             time: '5 days ago',
//                           ),
//                           _buildSuggestedVideo(
//                             thumbnail: 'https://via.placeholder.com/120x68',
//                             title: 'Build a Netflix Clone with Flutter',
//                             channel: 'Mobile Masters',
//                             views: '89K views',
//                             time: '1 week ago',
//                           ),
//                           _buildSuggestedVideo(
//                             thumbnail: 'https://via.placeholder.com/120x68',
//                             title: 'Firebase Authentication in Flutter',
//                             channel: 'Firebase Flutter',
//                             views: '56K views',
//                             time: '2 weeks ago',
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActionButton({
//     required Icon icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           icon,
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildComment({
//     required String name,
//     required String time,
//     required String comment,
//     required String likes,
//     required String replies,
//     required bool isLiked,
//     required Color profileColor,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 20),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CircleAvatar(
//             radius: 18,
//             backgroundColor: profileColor,
//             child: Text(
//               name[0],
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Text(
//                       time,
//                       style: TextStyle(
//                         color: Colors.grey[400],
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   comment,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 14,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     IconButton(
//                       onPressed: () {},
//                       icon: Icon(
//                         isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
//                         color: isLiked ? Colors.blue : Colors.grey,
//                         size: 18,
//                       ),
//                     ),
//                     Text(
//                       likes,
//                       style: const TextStyle(
//                         color: Colors.grey,
//                         fontSize: 12,
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     IconButton(
//                       onPressed: () {},
//                       icon: const Icon(
//                         Icons.thumb_down_alt_outlined,
//                         color: Colors.grey,
//                         size: 18,
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     TextButton(
//                       onPressed: () {},
//                       child: Text(
//                         'Reply',
//                         style: TextStyle(
//                           color: Colors.grey[400],
//                           fontSize: 12,
//                         ),
//                       ),
//                     ),
//                     const Spacer(),
//                     if (replies != '0')
//                       Row(
//                         children: [
//                           const Icon(
//                             Icons.subdirectory_arrow_right,
//                             color: Colors.grey,
//                             size: 18,
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             '$replies replies',
//                             style: const TextStyle(
//                               color: Colors.grey,
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSuggestedVideo({
//     required String thumbnail,
//     required String title,
//     required String channel,
//     required String views,
//     required String time,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         children: [
//           Container(
//             width: 120,
//             height: 68,
//             decoration: BoxDecoration(
//               color: Colors.grey[800],
//               borderRadius: BorderRadius.circular(4),
//               image: DecorationImage(
//                 image: NetworkImage(thumbnail),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: const Center(
//               child: Icon(
//                 Icons.play_arrow,
//                 color: Colors.white,
//                 size: 30,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w500,
//                     fontSize: 14,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   channel,
//                   style: TextStyle(
//                     color: Colors.grey[400],
//                     fontSize: 12,
//                   ),
//                 ),
//                 Text(
//                   '$views • $time',
//                   style: TextStyle(
//                     color: Colors.grey[400],
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           IconButton(
//             onPressed: () {},
//             icon: const Icon(
//               Icons.more_vert,
//               color: Colors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatNumber(int number) {
//     if (number >= 1000000) {
//       return '${(number / 1000000).toStringAsFixed(1)}M';
//     } else if (number >= 1000) {
//       return '${(number / 1000).toStringAsFixed(1)}K';
//     }
//     return number.toString();
//   }

//   void _showShareOptions(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.grey[900],
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text(
//                 'Share',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   _buildShareOption(Icons.message, 'Message'),
//                   _buildShareOption(Icons.email, 'Email'),
//                   _buildShareOption(Icons.copy, 'Copy link'),
//                   _buildShareOption(Icons.facebook, 'Facebook'),
//                   _buildShareOption(Icons.telegram, 'Telegram'),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               const Divider(color: Colors.grey),
//               ListTile(
//                 leading: const Icon(Icons.share, color: Colors.white),
//                 title: const Text(
//                   'Share video...',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildShareOption(IconData icon, String label) {
//     return Column(
//       children: [
//         CircleAvatar(
//           radius: 28,
//           backgroundColor: Colors.grey[800],
//           child: Icon(icon, color: Colors.white, size: 24),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: const TextStyle(color: Colors.white, fontSize: 12),
//         ),
//       ],
//     );
//   }

//   void _showDownloadOptions(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.grey[900],
//           title: const Text(
//             'Download video',
//             style: TextStyle(color: Colors.white),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.hd, color: Colors.white),
//                 title: const Text(
//                   'HD (1080p)',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 subtitle: const Text(
//                   '~350 MB',
//                   style: TextStyle(color: Colors.grey),
//                 ),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text('Downloading in HD quality'),
//                       backgroundColor: Colors.green,
//                     ),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.sd, color: Colors.white),
//                 title: const Text(
//                   'SD (720p)',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 subtitle: const Text(
//                   '~150 MB',
//                   style: TextStyle(color: Colors.grey),
//                 ),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text('Downloading in SD quality'),
//                       backgroundColor: Colors.green,
//                     ),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.smartphone, color: Colors.white),
//                 title: const Text(
//                   'Mobile (480p)',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 subtitle: const Text(
//                   '~75 MB',
//                   style: TextStyle(color: Colors.grey),
//                 ),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text('Downloading in Mobile quality'),
//                       backgroundColor: Colors.green,
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _showClipDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.grey[900],
//           title: const Text(
//             'Create clip',
//             style: TextStyle(color: Colors.white),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text(
//                 'Select start and end points for your clip',
//                 style: TextStyle(color: Colors.grey),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     children: [
//                       const Text(
//                         'Start',
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       const SizedBox(height: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 8,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[800],
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const Text(
//                           '00:00',
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const Text(
//                     '→',
//                     style: TextStyle(color: Colors.white, fontSize: 20),
//                   ),
//                   Column(
//                     children: [
//                       const Text(
//                         'End',
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       const SizedBox(height: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 8,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[800],
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const Text(
//                           '00:15',
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text(
//                 'Cancel',
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Clip created successfully'),
//                     backgroundColor: Colors.green,
//                   ),
//                 );
//               },
//               child: const Text('Create clip'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _showSaveOptions(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.grey[900],
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text(
//                 'Save to playlist',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               ListTile(
//                 leading: const Icon(Icons.add, color: Colors.white),
//                 title: const Text(
//                   'Create new playlist',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _createNewPlaylist(context);
//                 },
//               ),
//               const Divider(color: Colors.grey),
//               _buildPlaylistItem('Watch Later', Icons.watch_later),
//               _buildPlaylistItem('Favorites', Icons.favorite_border),
//               _buildPlaylistItem('Learning', Icons.school),
//               _buildPlaylistItem('Music', Icons.music_note),
//               _buildPlaylistItem('Gaming', Icons.sports_esports),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildPlaylistItem(String name, IconData icon) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.white),
//       title: Text(name, style: const TextStyle(color: Colors.white)),
//       trailing: Checkbox(
//         value: name == 'Learning', // Example: "Learning" playlist is checked
//         onChanged: (value) {
//           setState(() {
//             _isSaved = value ?? false;
//           });
//         },
//         fillColor: MaterialStateProperty.all(Colors.blue),
//       ),
//     );
//   }

//   void _createNewPlaylist(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.grey[900],
//           title: const Text(
//             'Create new playlist',
//             style: TextStyle(color: Colors.white),
//           ),
//           content: TextField(
//             decoration: InputDecoration(
//               hintText: 'Playlist name',
//               hintStyle: const TextStyle(color: Colors.grey),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             style: const TextStyle(color: Colors.white),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text(
//                 'Cancel',
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Playlist created'),
//                     backgroundColor: Colors.green,
//                   ),
//                 );
//               },
//               child: const Text('Create'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// Video Player Screen
class VideoPlayerScreen extends StatefulWidget {
  final String videoId;
  final String videoTitle;
  final String channelName;

  const VideoPlayerScreen({
    super.key,
    required this.videoId,
    required this.videoTitle,
    required this.channelName,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;
  bool _muted = false;
  bool _isSubscribed = false;
  bool _isLiked = false;
  bool _isDisliked = false;
  bool _isSaved = false;
  bool _isNotified = false;
  bool _isPlaying = true;
  bool _isExpandedDescription = false;
  bool _showAllComments = false;
  int _likeCount = 245000;
  int _dislikeCount = 3200;
  int _viewCount = 1250000;
  DateTime _uploadDate = DateTime.now().subtract(const Duration(days: 3));
  double _playbackRate = 1.0;
  int _currentQuality = 0; // 0: Auto, 1: 1080p, 2: 720p, 3: 480p, 4: 360p

  List<String> videoQualities = ['Auto', '1080p', '720p', '480p', '360p'];
  List<double> playbackRates = [0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0];

  @override
  void initState() {
    super.initState();

    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: true,
        captionLanguage: 'en',
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
        hideControls: false,
        hideThumbnail: false,
        showLiveFullscreenButton: false,
        controlsVisibleAtStart: true,
      ),
    )..addListener(_listener);
  }

  void _listener() {
    if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
      setState(() {
        _isPlaying = _controller.value.isPlaying;
      });
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_listener);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // APP BAR WITH VIDEO TITLE
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.black,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Expanded(
                    child: Text(
                      widget.videoTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: _searchPressed,
                    icon: const Icon(Icons.search, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: _moreOptionsPressed,
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                  ),
                ],
              ),
            ),

            // YOUTUBE PLAYER
            AspectRatio(
              aspectRatio: 16 / 9,
              child: YoutubePlayer(
                controller: _controller,
                showVideoProgressIndicator: true,
                progressIndicatorColor: Colors.red,
                progressColors: const ProgressBarColors(
                  playedColor: Colors.red,
                  handleColor: Colors.red,
                  backgroundColor: Colors.grey,
                  bufferedColor: Colors.grey,
                ),
                onReady: () {
                  setState(() {
                    _isPlayerReady = true;
                  });
                },
                onEnded: (data) {
                  _showVideoEndDialog(context);
                },
                bottomActions: [
                  CurrentPosition(),
                  ProgressBar(isExpanded: true),
                  RemainingDuration(),
                  PlaybackSpeedButton(
                    controller: _controller,
                  ),
                  FullScreenButton(
                    controller: _controller,
                  ),
                ],
                topActions: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _muted = !_muted;
                        _controller.mute();
                      });
                    },
                    icon: Icon(
                      _muted ? Icons.volume_off : Icons.volume_up,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // PLAYBACK CONTROLS BAR
            Container(
              color: Colors.grey[900],
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: _rewind10s,
                    icon: const Icon(Icons.replay_10, color: Colors.white),
                    tooltip: 'Rewind 10 seconds',
                  ),
                  IconButton(
                    onPressed: _togglePlayPause,
                    icon: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 28,
                    ),
                    tooltip: _isPlaying ? 'Pause' : 'Play',
                  ),
                  IconButton(
                    onPressed: _forward10s,
                    icon: const Icon(Icons.forward_10, color: Colors.white),
                    tooltip: 'Forward 10 seconds',
                  ),
                  IconButton(
                    onPressed: _showPlaybackSpeedOptions,
                    icon: const Icon(Icons.speed, color: Colors.white),
                    tooltip: 'Playback speed',
                  ),
                  IconButton(
                    onPressed: _showQualityOptions,
                    icon: const Icon(Icons.hd, color: Colors.white),
                    tooltip: 'Quality settings',
                  ),
                  IconButton(
                    onPressed: _toggleCaption,
                    icon: const Icon(Icons.closed_caption, color: Colors.white),
                    tooltip: 'Closed captions',
                  ),
                  IconButton(
                    onPressed: _toggleTheaterMode,
                    icon: const Icon(Icons.theaters, color: Colors.white),
                    tooltip: 'Theater mode',
                  ),
                ],
              ),
            ),

            // VIDEO DETAILS SECTION
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Video Title
                    _buildVideoTitleSection(),

                    // Channel Info and Subscribe
                    _buildChannelInfoSection(),

                    // Extended Action Buttons
                    _buildExtendedActionButtons(),

                    // Video Description
                    _buildDescriptionSection(),

                    // Comments Section
                    _buildCommentsSection(),

                    // Suggested Videos
                    _buildSuggestedVideosSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoTitleSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.videoTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${_formatNumber(_viewCount)} views • ${_formatTimeAgo(_uploadDate)}',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(2),
                ),
                child: const Text(
                  'NEW',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChannelInfoSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.grey[900],
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              _showChannelInfo(context);
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey[800],
              backgroundImage: const NetworkImage(
                'https://via.placeholder.com/40',
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () {
                _showChannelInfo(context);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.channelName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '5.2M subscribers',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              // Subscribe Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isSubscribed = !_isSubscribed;
                    if (_isSubscribed) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Subscribed to ${widget.channelName}'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: _isSubscribed ? Colors.grey[700] : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _isSubscribed ? Icons.check : Icons.add,
                        color: _isSubscribed ? Colors.white : Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _isSubscribed ? 'SUBSCRIBED' : 'SUBSCRIBE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Notification Bell
              IconButton(
                onPressed: () {
                  setState(() {
                    _isNotified = !_isNotified;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _isNotified
                            ? 'Notifications enabled for ${widget.channelName}'
                            : 'Notifications disabled for ${widget.channelName}',
                      ),
                      backgroundColor: Colors.grey[800],
                    ),
                  );
                },
                icon: Icon(
                  _isNotified ? Icons.notifications : Icons.notifications_off,
                  color: _isNotified ? Colors.white : Colors.grey[400],
                ),
              ),
              // More options
              IconButton(
                onPressed: () {
                  _showChannelOptions(context);
                },
                icon: const Icon(
                  Icons.more_vert,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExtendedActionButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      color: Colors.black,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Like Button with Count
              _buildExtendedActionButton(
                icon: Icon(
                  _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  color: _isLiked ? Colors.blue : Colors.white,
                ),
                label: _formatNumber(_likeCount),
                onTap: _handleLike,
                isActive: _isLiked,
              ),

              // Dislike Button with Count
              _buildExtendedActionButton(
                icon: Icon(
                  _isDisliked ? Icons.thumb_down : Icons.thumb_down_alt_outlined,
                  color: _isDisliked ? Colors.blue : Colors.white,
                ),
                label: _formatNumber(_dislikeCount),
                onTap: _handleDislike,
                isActive: _isDisliked,
              ),

              // Share Button
              _buildExtendedActionButton(
                icon: const Icon(Icons.share_outlined, color: Colors.white),
                label: 'Share',
                onTap: () => _showShareOptions(context),
              ),

              // Download Button
              _buildExtendedActionButton(
                icon: const Icon(Icons.download_outlined, color: Colors.white),
                label: 'Download',
                onTap: () => _showDownloadOptions(context),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Clip Button
              _buildExtendedActionButton(
                icon: const Icon(Icons.cut_outlined, color: Colors.white),
                label: 'Clip',
                onTap: () => _showClipDialog(context),
              ),

              // Save/Playlist Button
              _buildExtendedActionButton(
                icon: Icon(
                  _isSaved ? Icons.playlist_add_check : Icons.playlist_add,
                  color: _isSaved ? Colors.blue : Colors.white,
                ),
                label: 'Save',
                onTap: () => _showSaveOptions(context),
              ),

              // Remix Button
              _buildExtendedActionButton(
                icon: const Icon(Icons.edit_outlined, color: Colors.white),
                label: 'Remix',
                onTap: () => _showRemixOptions(context),
              ),

              // Report Button
              _buildExtendedActionButton(
                icon: const Icon(Icons.flag_outlined, color: Colors.white),
                label: 'Report',
                onTap: () => _showReportDialog(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExtendedActionButton({
    required Icon icon,
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? Colors.blue.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            icon,
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.blue : Colors.white,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Description header with expand/collapse
          Row(
            children: [
              Text(
                'Description',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpandedDescription = !_isExpandedDescription;
                  });
                },
                child: Text(
                  _isExpandedDescription ? 'Show less' : 'Show more',
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Description text
          Text(
            'Learn how to build beautiful Flutter apps with this comprehensive tutorial. '
            'We cover everything from basic widgets to advanced state management techniques.\n\n'
            'Timestamps:\n'
            '00:00 Introduction\n'
            '02:15 Project Setup\n'
            '05:30 Building UI\n'
            '12:45 State Management\n'
            '20:00 API Integration\n'
            '25:30 Testing\n'
            '30:00 Deployment\n\n'
            'Resources:\n'
            '• Source Code: https://github.com/example/flutter-tutorial\n'
            '• Flutter Documentation: https://flutter.dev\n'
            '• Dart Packages: https://pub.dev',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
            maxLines: _isExpandedDescription ? null : 3,
            overflow: _isExpandedDescription ? null : TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          
          // Hashtags
          Wrap(
            spacing: 8,
            children: [
              _buildHashtag('#Flutter'),
              _buildHashtag('#Dart'),
              _buildHashtag('#MobileDevelopment'),
              _buildHashtag('#Tutorial'),
              _buildHashtag('#Programming'),
            ],
          ),
          const SizedBox(height: 12),
          
          // Additional info
          _buildInfoRow(Icons.link, 'https://www.example.com/flutter-tutorial'),
          _buildInfoRow(Icons.location_on, 'Location added'),
          _buildInfoRow(Icons.music_note, 'Music in this video'),
          
          // License
          const SizedBox(height: 12),
          Text(
            'License: Standard YouTube License',
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHashtag(String tag) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Searching for $tag'),
            backgroundColor: Colors.blue,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          tag,
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[400], size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 14,
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 12),
        ],
      ),
    );
  }

  Widget _buildCommentsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.grey[900],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Comments Header with sorting
          Row(
            children: [
              Text(
                '1,245 Comments',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              PopupMenuButton<String>(
                icon: const Icon(Icons.sort, color: Colors.white),
                onSelected: (value) {
                  _sortComments(value);
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'top',
                    child: Text('Top comments'),
                  ),
                  const PopupMenuItem(
                    value: 'newest',
                    child: Text('Newest first'),
                  ),
                ],
              ),
            ],
          ),

          // Add Comment Section
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey[800],
                child: const Icon(
                  Icons.person,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Add a public comment...',
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                        ),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(color: Colors.white),
                      cursorColor: Colors.white,
                      maxLines: null,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'CANCEL',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                          ),
                          child: const Text('COMMENT'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Comments List
          const SizedBox(height: 24),
          if (!_showAllComments) ...[
            _buildComment(
              name: 'John Doe',
              time: '2 days ago',
              comment: 'Great tutorial! The explanation was very clear and easy to follow.',
              likes: '2.4K',
              replies: '45',
              isLiked: true,
              profileColor: Colors.blue,
              isPinned: true,
            ),
            _buildComment(
              name: 'Sarah Smith',
              time: '1 day ago',
              comment: 'Please make a tutorial about Riverpod and state management.',
              likes: '1.2K',
              replies: '12',
              isLiked: false,
              profileColor: Colors.pink,
            ),
          ] else ...[
            // Show all comments here
            _buildComment(
              name: 'Mike Johnson',
              time: '3 hours ago',
              comment: 'This is the best Flutter tutorial I\'ve ever watched!',
              likes: '456',
              replies: '8',
              isLiked: true,
              profileColor: Colors.green,
            ),
            _buildComment(
              name: 'Tech Guru',
              time: 'Just now',
              comment: 'Thanks for sharing! Can you cover Firebase integration?',
              likes: '23',
              replies: '0',
              isLiked: false,
              profileColor: Colors.orange,
            ),
            // Add more comments as needed
          ],

          // View more comments button
          if (!_showAllComments)
            Center(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    _showAllComments = true;
                  });
                },
                child: const Text(
                  'View all 1,245 comments',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildComment({
    required String name,
    required String time,
    required String comment,
    required String likes,
    required String replies,
    required bool isLiked,
    required Color profileColor,
    bool isPinned = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: profileColor,
            child: Text(
              name[0],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 12,
                      ),
                    ),
                    if (isPinned) ...[
                      const SizedBox(width: 8),
                      Icon(Icons.push_pin, color: Colors.grey[400], size: 12),
                      const SizedBox(width: 4),
                      Text(
                        'Pinned',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  comment,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        color: isLiked ? Colors.blue : Colors.grey,
                        size: 18,
                      ),
                    ),
                    Text(
                      likes,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.thumb_down_alt_outlined,
                        color: Colors.grey,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Reply',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (replies != '0')
                      Row(
                        children: [
                          const Icon(
                            Icons.subdirectory_arrow_right,
                            color: Colors.grey,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$replies replies',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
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
      ),
    );
  }

  Widget _buildSuggestedVideosSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Up next',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          // Autoplay toggle
          Row(
            children: [
              const Text(
                'Autoplay',
                style: TextStyle(color: Colors.white),
              ),
              const Spacer(),
              Switch(
                value: true,
                onChanged: (value) {},
                activeColor: Colors.blue,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSuggestedVideo(
            thumbnail: 'https://via.placeholder.com/120x68',
            title: 'Flutter State Management - Complete Guide',
            channel: 'Flutter Dev',
            views: '125K views',
            time: '5 days ago',
            duration: '25:30',
            isLive: false,
          ),
          _buildSuggestedVideo(
            thumbnail: 'https://via.placeholder.com/120x68',
            title: 'Build a Netflix Clone with Flutter',
            channel: 'Mobile Masters',
            views: '89K views',
            time: '1 week ago',
            duration: '42:15',
            isLive: false,
          ),
          _buildSuggestedVideo(
            thumbnail: 'https://via.placeholder.com/120x68',
            title: 'LIVE: Flutter Q&A Session',
            channel: 'Flutter Community',
            views: '12K watching',
            time: 'Live now',
            duration: 'LIVE',
            isLive: true,
          ),
          _buildSuggestedVideo(
            thumbnail: 'https://via.placeholder.com/120x68',
            title: 'Firebase Authentication in Flutter',
            channel: 'Firebase Flutter',
            views: '56K views',
            time: '2 weeks ago',
            duration: '18:45',
            isLive: false,
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestedVideo({
    required String thumbnail,
    required String title,
    required String channel,
    required String views,
    required String time,
    required String duration,
    required bool isLive,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 120,
                height: 68,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(4),
                  image: DecorationImage(
                    image: NetworkImage(thumbnail),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    duration,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              if (isLive)
                Positioned(
                  top: 4,
                  left: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: const Text(
                      'LIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  channel,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
                Text(
                  '$views • $time',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              _showVideoOptions(context);
            },
            icon: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // ========== HELPER METHODS ==========

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }

  String _formatTimeAgo(DateTime date) {
    final difference = DateTime.now().difference(date);
    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    }
    return 'Just now';
  }

  // ========== ACTION HANDLERS ==========

  void _handleLike() {
    setState(() {
      if (_isLiked) {
        _likeCount--;
      } else {
        _likeCount++;
        if (_isDisliked) {
          _isDisliked = false;
          _dislikeCount--;
        }
      }
      _isLiked = !_isLiked;
    });
  }

  void _handleDislike() {
    setState(() {
      if (_isDisliked) {
        _dislikeCount--;
      } else {
        _dislikeCount++;
        if (_isLiked) {
          _isLiked = false;
          _likeCount--;
        }
      }
      _isDisliked = !_isDisliked;
    });
  }

  void _togglePlayPause() {
    setState(() {
      if (_isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
      _isPlaying = !_isPlaying;
    });
  }

  void _rewind10s() {
    final currentPosition = _controller.value.position;
    _controller.seekTo(currentPosition - const Duration(seconds: 10));
  }

  void _forward10s() {
    final currentPosition = _controller.value.position;
    _controller.seekTo(currentPosition + const Duration(seconds: 10));
  }

  void _toggleCaption() {
    // Implement caption toggle logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Captions toggled'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _toggleTheaterMode() {
    // Implement theater mode toggle
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Theater mode toggled'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _showPlaybackSpeedOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Playback speed',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                itemCount: playbackRates.length,
                itemBuilder: (context, index) {
                  final rate = playbackRates[index];
                  return ListTile(
                    title: Text(
                      '${rate}x',
                      style: TextStyle(
                        color: _playbackRate == rate ? Colors.blue : Colors.white,
                        fontWeight: _playbackRate == rate ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    trailing: _playbackRate == rate
                        ? const Icon(Icons.check, color: Colors.blue)
                        : null,
                    onTap: () {
                      setState(() {
                        _playbackRate = rate;
                        _controller.setPlaybackRate(rate);
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showQualityOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Quality',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                itemCount: videoQualities.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      videoQualities[index],
                      style: TextStyle(
                        color: _currentQuality == index ? Colors.blue : Colors.white,
                        fontWeight: _currentQuality == index ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    trailing: _currentQuality == index
                        ? const Icon(Icons.check, color: Colors.blue)
                        : null,
                    onTap: () {
                      setState(() {
                        _currentQuality = index;
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Quality changed to ${videoQualities[index]}'),
                          backgroundColor: Colors.blue,
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _searchPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Search pressed'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _moreOptionsPressed() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.cast, color: Colors.white),
                title: const Text('Cast', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showCastDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.white),
                title: const Text('Stats for nerds', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showStatsDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.white),
                title: const Text('Playback settings', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showPlaybackSettings(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.translate, color: Colors.white),
                title: const Text('Translate', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showTranslateOptions(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.feedback, color: Colors.white),
                title: const Text('Send feedback', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showFeedbackDialog(context);
                },
              ),
              const Divider(color: Colors.grey),
              ListTile(
                leading: const Icon(Icons.help_outline, color: Colors.white),
                title: const Text('Help', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showHelpDialog(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ========== DIALOGS AND BOTTOM SHEETS ==========

  void _showChannelInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey[800],
                backgroundImage: const NetworkImage('https://via.placeholder.com/80'),
              ),
              const SizedBox(height: 16),
              Text(
                widget.channelName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '5.2M subscribers • 245 videos',
                style: TextStyle(
                  color: Colors.grey[400],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Official channel for Flutter tutorials and guides. '
                'Learn how to build beautiful mobile apps with Flutter and Dart.',
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _isSubscribed = !_isSubscribed;
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isSubscribed ? Colors.grey[700] : Colors.red,
                    ),
                    child: Text(
                      _isSubscribed ? 'SUBSCRIBED' : 'SUBSCRIBE',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Navigate to channel screen
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                    ),
                    child: const Text(
                      'VIEW CHANNEL',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showChannelOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.notifications, color: Colors.white),
                title: const Text(
                  'Notification settings',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showNotificationSettings(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_add, color: Colors.white),
                title: const Text(
                  'Share channel',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showShareOptions(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.report, color: Colors.white),
                title: const Text(
                  'Report channel',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showReportDialog(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showShareOptions(BuildContext context) {
    // Implementation same as before
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Share',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildShareOption(Icons.message, 'Message'),
                  _buildShareOption(Icons.email, 'Email'),
                  _buildShareOption(Icons.copy, 'Copy link'),
                  _buildShareOption(Icons.facebook, 'Facebook'),
                  _buildShareOption(Icons.telegram, 'Telegram'),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(color: Colors.grey),
              ListTile(
                leading: const Icon(Icons.share, color: Colors.white),
                title: const Text(
                  'Share video...',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShareOption(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.grey[800],
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  void _showDownloadOptions(BuildContext context) {
    // Implementation same as before
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Download video',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.hd, color: Colors.white),
                title: const Text(
                  'HD (1080p)',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  '~350 MB',
                  style: TextStyle(color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Downloading in HD quality'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.sd, color: Colors.white),
                title: const Text(
                  'SD (720p)',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  '~150 MB',
                  style: TextStyle(color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Downloading in SD quality'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.smartphone, color: Colors.white),
                title: const Text(
                  'Mobile (480p)',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  '~75 MB',
                  style: TextStyle(color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Downloading in Mobile quality'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showClipDialog(BuildContext context) {
    // Implementation same as before
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Create clip',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select start and end points for your clip',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      const Text(
                        'Start',
                        style: TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '00:00',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    '→',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  Column(
                    children: [
                      const Text(
                        'End',
                        style: TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '00:15',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Clip created successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Create clip'),
            ),
          ],
        );
      },
    );
  }

  void _showSaveOptions(BuildContext context) {
    // Implementation same as before
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Save to playlist',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.add, color: Colors.white),
                title: const Text(
                  'Create new playlist',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _createNewPlaylist(context);
                },
              ),
              const Divider(color: Colors.grey),
              _buildPlaylistItem('Watch Later', Icons.watch_later),
              _buildPlaylistItem('Favorites', Icons.favorite_border),
              _buildPlaylistItem('Learning', Icons.school),
              _buildPlaylistItem('Music', Icons.music_note),
              _buildPlaylistItem('Gaming', Icons.sports_esports),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPlaylistItem(String name, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(name, style: const TextStyle(color: Colors.white)),
      trailing: Checkbox(
        value: name == 'Learning',
        onChanged: (value) {
          setState(() {
            _isSaved = value ?? false;
          });
        },
        fillColor: MaterialStateProperty.all(Colors.blue),
      ),
    );
  }

  void _createNewPlaylist(BuildContext context) {
    // Implementation same as before
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Create new playlist',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            decoration: InputDecoration(
              hintText: 'Playlist name',
              hintStyle: const TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Playlist created'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Create'),
            ),
          ],
        );
      },
    );
  }

  void _showRemixOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Create a remix',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.cut, color: Colors.white),
                title: const Text(
                  'Create a short',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _createShort(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.auto_awesome, color: Colors.white),
                title: const Text(
                  'AI remix',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showAIRemixOptions(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.audiotrack, color: Colors.white),
                title: const Text(
                  'Sound remix',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showSoundRemixOptions(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Report',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Why are you reporting this video?',
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              ...['Harassment', 'Violence', 'Hate speech', 'Spam', 'Infringes my rights']
                  .map((reason) => ListTile(
                        title: Text(reason, style: const TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Thank you for your report'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ))
                  .toList(),
            ],
          ),
        );
      },
    );
  }

  void _showVideoOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.add_to_queue, color: Colors.white),
                title: const Text('Add to queue', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Added to queue'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.watch_later, color: Colors.white),
                title: const Text('Save to Watch Later', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Saved to Watch Later'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.share, color: Colors.white),
                title: const Text('Share', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showShareOptions(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.not_interested, color: Colors.white),
                title: const Text('Not interested', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Video removed from recommendations'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.block, color: Colors.white),
                title: const Text('Don\'t recommend channel', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Channel hidden from recommendations'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.flag, color: Colors.white),
                title: const Text('Report', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showReportDialog(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showVideoEndDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Video ended',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'What would you like to do next?',
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _controller.seekTo(Duration.zero);
                _controller.play();
              },
              child: const Text('Replay', style: TextStyle(color: Colors.blue)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Play next video
              },
              child: const Text('Next video', style: TextStyle(color: Colors.blue)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close', style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }

  void _sortComments(String sortType) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sorted by ${sortType == 'top' ? 'top comments' : 'newest first'}'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _showCastDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Cast to device', style: TextStyle(color: Colors.white)),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Looking for devices...', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 16),
              CircularProgressIndicator(),
            ],
          ),
        );
      },
    );
  }

  void _showStatsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Stats for nerds', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatRow('Video ID', widget.videoId),
              _buildStatRow('Resolution', '1920x1080'),
              _buildStatRow('FPS', '60'),
              _buildStatRow('Codec', 'AVC1.4D401F'),
              _buildStatRow('Bitrate', '5.2 Mbps'),
              _buildStatRow('Buffer health', '15.2s'),
              _buildStatRow('Current / Optimal Res', '1920x1080 @60'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  void _showPlaybackSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Playback settings', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('Autoplay', style: TextStyle(color: Colors.white)),
                value: true,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Always show captions', style: TextStyle(color: Colors.white)),
                value: false,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Annotations', style: TextStyle(color: Colors.white)),
                value: true,
                onChanged: (value) {},
              ),
            ],
          ),
        );
      },
    );
  }

  void _showNotificationSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Notification settings', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('All notifications', style: TextStyle(color: Colors.white)),
                value: _isNotified,
                onChanged: (value) {
                  setState(() {
                    _isNotified = value;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Personalized notifications', style: TextStyle(color: Colors.white)),
                value: true,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Community posts', style: TextStyle(color: Colors.white)),
                value: false,
                onChanged: (value) {},
              ),
            ],
          ),
        );
      },
    );
  }

  void _showTranslateOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Translate',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...['English', 'Spanish', 'French', 'German', 'Japanese']
                  .map((language) => ListTile(
                        title: Text(language, style: const TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Translating to $language'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ))
                  .toList(),
            ],
          ),
        );
      },
    );
  }

  void _showFeedbackDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Send feedback', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Describe your issue or suggestion...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                style: const TextStyle(color: Colors.white),
                maxLines: 5,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Feedback sent. Thank you!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Send'),
            ),
          ],
        );
      },
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Help & Support', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Help Center', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  // Open help center
                },
              ),
              ListTile(
                title: const Text('Community Guidelines', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  // Open guidelines
                },
              ),
              ListTile(
                title: const Text('Terms of Service', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  // Open terms
                },
              ),
              ListTile(
                title: const Text('Privacy Policy', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  // Open privacy policy
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _createShort(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Create a Short', style: TextStyle(color: Colors.white)),
          content: const Text(
            'Select a 15-60 second clip from this video to create a Short.',
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Short created successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Create Short'),
            ),
          ],
        );
      },
    );
  }

  void _showAIRemixOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'AI Remix Options',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...['Create summary', 'Change style', 'Add effects', 'Translate voice']
                  .map((option) => ListTile(
                        title: Text(option, style: const TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Creating $option...'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ))
                  .toList(),
            ],
          ),
        );
      },
    );
  }

  void _showSoundRemixOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Sound Remix',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Use this sound in your own video',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opening sound remix editor'),
                      backgroundColor: Colors.blue,
                    ),
                  );
                },
                child: const Text('Use this sound'),
              ),
            ],
          ),
        );
      },
    );
  }
}