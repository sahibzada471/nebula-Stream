// import 'package:flutter/material.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// // Regular Video Player Screen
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

//   @override
//   void initState() {
//     super.initState();
//     // Initialize the YouTube player controller
//     _controller = YoutubePlayerController(
//       initialVideoId: widget.videoId,
//       flags: const YoutubePlayerFlags(
//         autoPlay: true,
//         mute: false,
//         enableCaption: true,
//         captionLanguage: 'en',
//         disableDragSeek: false,
//         loop: false,
//         forceHD: false,
//         hideControls: false,
//         controlsVisibleAtStart: true,
//       ),
//     )..addListener(() {
//         if (_isPlayerReady && mounted) {
//           setState(() {});
//         }
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           widget.videoTitle.length > 30
//               ? '${widget.videoTitle.substring(0, 30)}...'
//               : widget.videoTitle,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // YouTube Player
//             Container(
//               color: Colors.black,
//               child: YoutubePlayer(
//                 controller: _controller,
//                 aspectRatio: 16 / 9,
//                 showVideoProgressIndicator: true,
//                 progressIndicatorColor: Colors.red,
//                 progressColors: const ProgressBarColors(
//                   playedColor: Colors.red,
//                   handleColor: Colors.red,
//                   backgroundColor: Colors.grey,
//                   bufferedColor: Colors.grey,
//                 ),
//                 onReady: () {
//                   _isPlayerReady = true;
//                 },
//                 onEnded: (data) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text('Video ended'),
//                       backgroundColor: Colors.red,
//                       duration: Duration(seconds: 2),
//                     ),
//                   );
//                 },
//               ),
//             ),
            
//             // Video Details
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Video Title
//                       Text(
//                         widget.videoTitle,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
                      
//                       // Channel Info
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
                      
//                       // Video Description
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
//                               'Learn how to build beautiful Flutter apps with this comprehensive tutorial. We cover everything from basic widgets to advanced state management.',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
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
// }