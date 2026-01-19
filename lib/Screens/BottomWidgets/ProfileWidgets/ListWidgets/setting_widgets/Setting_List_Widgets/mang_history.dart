// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:cached_network_image/cached_network_image.dart';


// class YouTubeHistoryUI extends StatefulWidget {
//   const YouTubeHistoryUI({super.key});

//   @override
//   State<YouTubeHistoryUI> createState() => _YouTubeHistoryUIState();
// }

// class _YouTubeHistoryUIState extends State<YouTubeHistoryUI> {
//   List<HistoryItem> historyItems = [];
//   bool _showSearchBar = false;
//   final TextEditingController _searchController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
  
//   @override
//   void initState() {
//     super.initState();
//     _loadHistoryItems();
//   }
  
//   void _loadHistoryItems() {
//     historyItems = [
//       HistoryItem(
//         id: '1',
//         title: 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//         channelName: 'CodeWithAndrea',
//         thumbnailUrl: 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
//         channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
//         duration: '12:45',
//         views: '245K',
//         uploadTime: '2 days ago',
//         watchedAt: DateTime.now().subtract(const Duration(hours: 2)),
//         isWatched: true,
//       ),
//       HistoryItem(
//         id: '2',
//         title: 'Build a YouTube Clone with Flutter | Complete Tutorial',
//         channelName: 'Flutter Explained',
//         thumbnailUrl: 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
//         channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
//         duration: '45:23',
//         views: '189K',
//         uploadTime: '1 week ago',
//         watchedAt: DateTime.now().subtract(const Duration(days: 1)),
//         isWatched: true,
//       ),
//       HistoryItem(
//         id: '3',
//         title: 'Advanced Flutter Animations - Mastering Hero, AnimatedBuilder and Custom Painter',
//         channelName: 'Flutter Mastery',
//         thumbnailUrl: 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
//         channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
//         duration: '32:15',
//         views: '89K',
//         uploadTime: '3 weeks ago',
//         watchedAt: DateTime.now().subtract(const Duration(days: 3)),
//         isWatched: true,
//       ),
//       HistoryItem(
//         id: '4',
//         title: 'State Management in Flutter - Provider vs Bloc vs Riverpod',
//         channelName: 'Flutter Community',
//         thumbnailUrl: 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
//         channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
//         duration: '58:42',
//         views: '156K',
//         uploadTime: '1 month ago',
//         watchedAt: DateTime.now().subtract(const Duration(days: 7)),
//         isWatched: true,
//       ),
//       HistoryItem(
//         id: '5',
//         title: 'Flutter Firebase Full Course - Build a Social Media App',
//         channelName: 'Firebase Flutter',
//         thumbnailUrl: 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
//         channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
//         duration: '3:15:22',
//         views: '342K',
//         uploadTime: '2 months ago',
//         watchedAt: DateTime.now().subtract(const Duration(days: 15)),
//         isWatched: true,
//       ),
//     ];
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: _buildAppBar(),
//       body: _buildBody(),
//     );
//   }
  
//   PreferredSizeWidget _buildAppBar() {
//     if (_showSearchBar) {
//       return AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             setState(() {
//               _showSearchBar = false;
//               _searchController.clear();
//             });
//           },
//         ),
//         title: TextField(
//           controller: _searchController,
//           autofocus: true,
//           decoration: InputDecoration(
//             hintText: 'Search watch history',
//             border: InputBorder.none,
//             suffixIcon: IconButton(
//               icon: const Icon(Icons.close),
//               onPressed: () {
//                 _searchController.clear();
//               },
//             ),
//           ),
//           onChanged: (value) {
//             _filterHistory(value);
//           },
//         ),
//       );
//     }
    
//     return AppBar(
//       title: const Text('Watch history'),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.search),
//           onPressed: () {
//             setState(() {
//               _showSearchBar = true;
//             });
//           },
//         ),
//         PopupMenuButton<String>(
//           onSelected: (value) {
//             _handlePopupMenuSelection(value);
//           },
//           itemBuilder: (BuildContext context) {
//             return [
//               const PopupMenuItem(
//                 value: 'clear_all',
//                 child: Row(
//                   children: [
//                     Icon(Icons.delete_outline, size: 20),
//                     SizedBox(width: 12),
//                     Text('Clear all watch history'),
//                   ],
//                 ),
//               ),
//               const PopupMenuItem(
//                 value: 'pause_history',
//                 child: Row(
//                   children: [
//                     Icon(Icons.pause_circle_outline, size: 20),
//                     SizedBox(width: 12),
//                     Text('Pause watch history'),
//                   ],
//                 ),
//               ),
//               const PopupMenuItem(
//                 value: 'manage_history',
//                 child: Row(
//                   children: [
//                     Icon(Icons.settings, size: 20),
//                     SizedBox(width: 12),
//                     Text('Manage all history'),
//                   ],
//                 ),
//               ),
//               const PopupMenuItem(
//                 value: 'privacy',
//                 child: Row(
//                   children: [
//                     Icon(Icons.privacy_tip_outlined, size: 20),
//                     SizedBox(width: 12),
//                     Text('Privacy settings'),
//                   ],
//                 ),
//               ),
//             ];
//           },
//         ),
//       ],
//     );
//   }
  
//   Widget _buildBody() {
//     if (historyItems.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.history_outlined,
//               size: 80,
//               color: Colors.grey,
//             ),
//             const SizedBox(height: 20),
//             Text(
//               'No watch history',
//               style: Theme.of(context).textTheme.titleLarge,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Videos you watch will appear here',
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 24),
//             ElevatedButton(
//               onPressed: () {
//                 _loadHistoryItems();
//                 setState(() {});
//               },
//               child: const Text('Load Sample History'),
//             ),
//           ],
//         ),
//       );
//     }
    
//     return RefreshIndicator(
//       onRefresh: () async {
//         await Future.delayed(const Duration(seconds: 1));
//         setState(() {
//           _loadHistoryItems();
//         });
//       },
//       child: Column(
//         children: [
//           _buildHistoryStats(),
//           Expanded(
//             child: ListView.builder(
//               controller: _scrollController,
//               itemCount: historyItems.length,
//               itemBuilder: (context, index) {
//                 return _buildHistoryItem(historyItems[index]);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildHistoryStats() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surfaceVariant,
//         border: Border(
//           bottom: BorderSide(
//             color: Theme.of(context).dividerColor,
//             width: 0.5,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: Theme.of(context).primaryColor.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               Icons.history,
//               size: 24,
//               color: Theme.of(context).primaryColor,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Watch history',
//                   style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   'Videos you\'ve watched will appear here',
//                   style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           OutlinedButton(
//             onPressed: () {
//               _showClearHistoryDialog();
//             },
//             style: OutlinedButton.styleFrom(
//               side: BorderSide(
//                 color: Theme.of(context).colorScheme.outline,
//               ),
//             ),
//             child: Text(
//               'Clear all',
//               style: TextStyle(
//                 color: Theme.of(context).colorScheme.error,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
//   Widget _buildHistoryItem(HistoryItem item) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: Theme.of(context).dividerColor,
//             width: 0.5,
//           ),
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Thumbnail with duration
//           SizedBox(
//             width: 160,
//             child: Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 Container(
//                   width: 160,
//                   height: 90,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: Colors.grey[300],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: CachedNetworkImage(
//                       imageUrl: item.thumbnailUrl,
//                       fit: BoxFit.cover,
//                       placeholder: (context, url) => Container(
//                         color: Colors.grey[300],
//                         child: const Center(
//                           child: CircularProgressIndicator(),
//                         ),
//                       ),
//                       errorWidget: (context, url, error) => Container(
//                         color: Colors.grey[300],
//                         child: const Icon(Icons.error),
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Duration badge
//                 Container(
//                   margin: const EdgeInsets.all(4),
//                   padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//                   decoration: BoxDecoration(
//                     color: Colors.black87,
//                     borderRadius: BorderRadius.circular(3),
//                   ),
//                   child: Text(
//                     item.duration,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 10,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 12),
//           // Video info
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 // Title
//                 Text(
//                   item.title,
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                     fontWeight: FontWeight.w500,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 // Channel name
//                 Row(
//                   children: [
//                     Flexible(
//                       child: Text(
//                         item.channelName,
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 // Views and time
//                 SizedBox(
//                   width: double.infinity,
//                   child: Wrap(
//                     spacing: 4,
//                     runSpacing: 4,
//                     children: [
//                       Text(
//                         '${item.views} views',
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
//                         ),
//                       ),
//                       const Text('•'),
//                       Text(
//                         item.uploadTime,
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 // Watched time
//                 Text(
//                   'Watched ${_formatTimeAgo(item.watchedAt)}',
//                   style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                     color: Theme.of(context).colorScheme.primary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // More options button
//           IconButton(
//             icon: const Icon(Icons.more_vert, size: 20),
//             onPressed: () {
//               _showHistoryItemOptions(item);
//             },
//           ),
//         ],
//       ),
//     );
//   }
  
//   String _formatTimeAgo(DateTime date) {
//     final now = DateTime.now();
//     final difference = now.difference(date);
    
//     if (difference.inMinutes < 1) {
//       return 'just now';
//     } else if (difference.inMinutes < 60) {
//       return '${difference.inMinutes}m ago';
//     } else if (difference.inHours < 24) {
//       return '${difference.inHours}h ago';
//     } else if (difference.inDays < 7) {
//       return '${difference.inDays}d ago';
//     } else if (difference.inDays < 30) {
//       final weeks = (difference.inDays / 7).floor();
//       return '${weeks}w ago';
//     } else {
//       return DateFormat('MMM d, yyyy').format(date);
//     }
//   }
  
//   void _showClearHistoryDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Clear all watch history?'),
//         content: const Text('This will remove all videos from your watch history across all devices.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               setState(() {
//                 historyItems.clear();
//               });
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('Watch history cleared'),
//                   duration: Duration(seconds: 2),
//                 ),
//               );
//             },
//             style: TextButton.styleFrom(
//               foregroundColor: Colors.red,
//             ),
//             child: const Text('Clear'),
//           ),
//         ],
//       ),
//     );
//   }
  
//   void _showHistoryItemOptions(HistoryItem item) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) => SafeArea(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const SizedBox(height: 12),
//             Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: const Icon(Icons.playlist_play),
//               title: const Text('Add to queue'),
//               onTap: () {
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.watch_later_outlined),
//               title: const Text('Save to Watch later'),
//               onTap: () {
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.playlist_add),
//               title: const Text('Save to playlist'),
//               onTap: () {
//                 Navigator.pop(context);
//               },
//             ),
//             const Divider(),
//             ListTile(
//               leading: const Icon(Icons.not_interested),
//               title: const Text('Not interested'),
//               onTap: () {
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.block),
//               title: const Text('Don\'t recommend channel'),
//               onTap: () {
//                 Navigator.pop(context);
//               },
//             ),
//             const Divider(),
//             ListTile(
//               leading: const Icon(Icons.delete_outline, color: Colors.red),
//               title: const Text('Remove from watch history',
//                 style: TextStyle(color: Colors.red),
//               ),
//               onTap: () {
//                 _removeFromHistory(item.id);
//                 Navigator.pop(context);
//               },
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       ),
//     );
//   }
  
//   void _removeFromHistory(String id) {
//     setState(() {
//       historyItems.removeWhere((item) => item.id == id);
//     });
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: const Text('Removed from watch history'),
//         duration: const Duration(seconds: 2),
//         action: SnackBarAction(
//           label: 'Undo',
//           onPressed: () {
//             // Implement undo logic here
//             _loadHistoryItems();
//             setState(() {});
//           },
//         ),
//       ),
//     );
//   }
  
//   void _handlePopupMenuSelection(String value) {
//     switch (value) {
//       case 'clear_all':
//         _showClearHistoryDialog();
//         break;
//       case 'pause_history':
//         _showPauseHistoryDialog();
//         break;
//       case 'manage_history':
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => const HistorySettingsPage(),
//           ),
//         );
//         break;
//       case 'privacy':
//         _showPrivacyDialog();
//         break;
//     }
//   }
  
//   void _showPauseHistoryDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Pause watch history?'),
//         content: const Text('When paused, videos you watch won\'t be added to your history. Your existing history will be saved.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('Watch history paused'),
//                   duration: Duration(seconds: 2),
//                 ),
//               );
//             },
//             child: const Text('Pause'),
//           ),
//         ],
//       ),
//     );
//   }
  
//   void _showPrivacyDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Privacy Settings'),
//         content: const Text('Manage your privacy settings for YouTube history and activity.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Close'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const HistorySettingsPage(),
//                 ),
//               );
//             },
//             child: const Text('Go to Settings'),
//           ),
//         ],
//       ),
//     );
//   }
  
//   void _filterHistory(String query) {
//     // Implement search functionality
//     _loadHistoryItems();
//     if (query.isNotEmpty) {
//       setState(() {
//         historyItems = historyItems.where((item) {
//           return item.title.toLowerCase().contains(query.toLowerCase()) ||
//                  item.channelName.toLowerCase().contains(query.toLowerCase());
//         }).toList();
//       });
//     } else {
//       setState(() {
//         _loadHistoryItems();
//       });
//     }
//   }
// }

// class HistoryItem {
//   final String id;
//   final String title;
//   final String channelName;
//   final String thumbnailUrl;
//   final String channelAvatar;
//   final String duration;
//   final String views;
//   final String uploadTime;
//   final DateTime watchedAt;
//   final bool isWatched;
  
//   HistoryItem({
//     required this.id,
//     required this.title,
//     required this.channelName,
//     required this.thumbnailUrl,
//     required this.channelAvatar,
//     required this.duration,
//     required this.views,
//     required this.uploadTime,
//     required this.watchedAt,
//     required this.isWatched,
//   });
// }

// // Updated HistorySettingsPage without layout errors
// class HistorySettingsPage extends StatelessWidget {
//   const HistorySettingsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('History settings'),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Auto-delete section
//             _buildSettingSection(
//               context,
//               title: 'Auto-delete',
//               children: [
//                 _buildSettingTile(
//                   context,
//                   title: 'Auto-delete activity older than',
//                   subtitle: '3 months',
//                   onTap: () => _showAutoDeleteDialog(context),
//                 ),
//               ],
//             ),
            
//             // Activity controls
//             _buildSettingSection(
//               context,
//               title: 'Activity controls',
//               children: [
//                 _buildSwitchTile(
//                   context,
//                   title: 'Web & App Activity',
//                   subtitle: 'Saves your activity on Google sites and apps',
//                   value: true,
//                   onChanged: (value) {},
//                 ),
//                 _buildSwitchTile(
//                   context,
//                   title: 'YouTube History',
//                   subtitle: 'Saves your YouTube watch history',
//                   value: true,
//                   onChanged: (value) {},
//                 ),
//                 _buildSwitchTile(
//                   context,
//                   title: 'Location History',
//                   subtitle: 'Saves where you go with your devices',
//                   value: false,
//                   onChanged: (value) {},
//                 ),
//               ],
//             ),
            
//             // Other settings
//             _buildSettingSection(
//               context,
//               title: 'Other Google Activity',
//               children: [
//                 _buildSettingTile(
//                   context,
//                   title: 'Delete activity by',
//                   subtitle: 'Delete by date or product',
//                   onTap: () {},
//                 ),
//                 _buildSettingTile(
//                   context,
//                   title: 'Download your data',
//                   subtitle: 'Get a copy of your data',
//                   onTap: () {},
//                 ),
//               ],
//             ),
            
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
  
//   Widget _buildSettingSection(
//     BuildContext context,
//     {
//       required String title,
//       required List<Widget> children,
//     }
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
//           child: Text(
//             title,
//             style: Theme.of(context).textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         ...children,
//         const Divider(height: 1),
//       ],
//     );
//   }
  
//   Widget _buildSettingTile(
//     BuildContext context,
//     {
//       required String title,
//       required String subtitle,
//       required VoidCallback onTap,
//     }
//   ) {
//     return ListTile(
//       title: Text(title),
//       subtitle: Text(
//         subtitle,
//         maxLines: 2,
//         overflow: TextOverflow.ellipsis,
//       ),
//       trailing: const Icon(Icons.chevron_right),
//       onTap: onTap,
//     );
//   }
  
//   Widget _buildSwitchTile(
//     BuildContext context,
//     {
//       required String title,
//       required String subtitle,
//       required bool value,
//       required Function(bool) onChanged,
//     }
//   ) {
//     return ListTile(
//       title: Text(title),
//       subtitle: Text(
//         subtitle,
//         maxLines: 2,
//         overflow: TextOverflow.ellipsis,
//       ),
//       trailing: Switch(
//         value: value,
//         onChanged: onChanged,
//       ),
//     );
//   }
  
//   void _showAutoDeleteDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Auto-delete activity older than'),
//         content: SizedBox(
//           width: double.maxFinite,
//           child: ListView(
//             shrinkWrap: true,
//             children: [
//               _buildAutoDeleteOption('3 months', true, () {
//                 Navigator.pop(context);
//               }),
//               _buildAutoDeleteOption('18 months', false, () {
//                 Navigator.pop(context);
//               }),
//               _buildAutoDeleteOption('36 months', false, () {
//                 Navigator.pop(context);
//               }),
//               _buildAutoDeleteOption('Keep until I delete manually', false, () {
//                 Navigator.pop(context);
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildAutoDeleteOption(String text, bool selected, VoidCallback onTap) {
//     return ListTile(
//       title: Text(text),
//       trailing: selected ? const Icon(Icons.check) : null,
//       onTap: onTap,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart'; // Add this package

class YouTubeHistoryUI extends StatefulWidget {
  const YouTubeHistoryUI({super.key});

  @override
  State<YouTubeHistoryUI> createState() => _YouTubeHistoryUIState();
}

class _YouTubeHistoryUIState extends State<YouTubeHistoryUI> {
  List<HistoryItem> historyItems = [];
  bool _showSearchBar = false;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  // Add video IDs for YouTube videos (use actual YouTube video IDs)
  final Map<String, String> videoIdMap = {
    '1': 'x0uinJvhNxI', // Flutter Tutorial
    '2': 'vqPG1tU6-c0', // YouTube Clone
    '3': '6jP9g-5mNkY', // Advanced Animations
    '4': 'dnW0NunWBTM', // State Management
    '5': 'VPvVD8t02U8', // Firebase Course
  };
  
  @override
  void initState() {
    super.initState();
    _loadHistoryItems();
  }
  
  void _loadHistoryItems() {
    historyItems = [
      HistoryItem(
        id: '1',
        title: 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
        channelName: 'CodeWithAndrea',
        thumbnailUrl: 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
        channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
        duration: '12:45',
        views: '245K',
        uploadTime: '2 days ago',
        watchedAt: DateTime.now().subtract(const Duration(hours: 2)),
        isWatched: true,
        videoId: 'x0uinJvhNxI',
      ),
      HistoryItem(
        id: '2',
        title: 'Build a YouTube Clone with Flutter | Complete Tutorial',
        channelName: 'Flutter Explained',
        thumbnailUrl: 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
        channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
        duration: '45:23',
        views: '189K',
        uploadTime: '1 week ago',
        watchedAt: DateTime.now().subtract(const Duration(days: 1)),
        isWatched: true,
        videoId: 'vqPG1tU6-c0',
      ),
      HistoryItem(
        id: '3',
        title: 'Advanced Flutter Animations - Mastering Hero, AnimatedBuilder and Custom Painter',
        channelName: 'Flutter Mastery',
        thumbnailUrl: 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
        channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
        duration: '32:15',
        views: '89K',
        uploadTime: '3 weeks ago',
        watchedAt: DateTime.now().subtract(const Duration(days: 3)),
        isWatched: true,
        videoId: '6jP9g-5mNkY',
      ),
      HistoryItem(
        id: '4',
        title: 'State Management in Flutter - Provider vs Bloc vs Riverpod',
        channelName: 'Flutter Community',
        thumbnailUrl: 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
        channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
        duration: '58:42',
        views: '156K',
        uploadTime: '1 month ago',
        watchedAt: DateTime.now().subtract(const Duration(days: 7)),
        isWatched: true,
        videoId: 'dnW0NunWBTM',
      ),
      HistoryItem(
        id: '5',
        title: 'Flutter Firebase Full Course - Build a Social Media App',
        channelName: 'Firebase Flutter',
        thumbnailUrl: 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
        channelAvatar: 'https://yt3.googleusercontent.com/ytc/AL5GRJXK0v4KvCqQXrqey-KK2DZQvjJ6fRcXKQYQ2Q=s176-c-k-c0x00ffffff-no-rj',
        duration: '3:15:22',
        views: '342K',
        uploadTime: '2 months ago',
        watchedAt: DateTime.now().subtract(const Duration(days: 15)),
        isWatched: true,
        videoId: 'VPvVD8t02U8',
      ),
    ];
  }
  
  // Function to play video
  void _playVideo(HistoryItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(
          videoId: item.videoId,
          title: item.title,
          channelName: item.channelName, videoTitle: item.title,
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }
  
  PreferredSizeWidget _buildAppBar() {
    if (_showSearchBar) {
      return AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _showSearchBar = false;
              _searchController.clear();
            });
          },
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search watch history',
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                _searchController.clear();
              },
            ),
          ),
          onChanged: (value) {
            _filterHistory(value);
          },
        ),
      );
    }
    
    return AppBar(
      title: const Text('Watch history'),
      actions: [
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            setState(() {
              _showSearchBar = true;
            });
          },
        ),
        PopupMenuButton<String>(
          onSelected: (value) {
            _handlePopupMenuSelection(value);
          },
          itemBuilder: (BuildContext context) {
            return [
              const PopupMenuItem(
                value: 'clear_all',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, size: 20),
                    SizedBox(width: 12),
                    Text('Clear all watch history'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'pause_history',
                child: Row(
                  children: [
                    Icon(Icons.pause_circle_outline, size: 20),
                    SizedBox(width: 12),
                    Text('Pause watch history'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'manage_history',
                child: Row(
                  children: [
                    Icon(Icons.settings, size: 20),
                    SizedBox(width: 12),
                    Text('Manage all history'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'privacy',
                child: Row(
                  children: [
                    Icon(Icons.privacy_tip_outlined, size: 20),
                    SizedBox(width: 12),
                    Text('Privacy settings'),
                  ],
                ),
              ),
            ];
          },
        ),
      ],
    );
  }
  
  Widget _buildBody() {
    if (historyItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.history_outlined,
              size: 80,
              color: Colors.grey,
            ),
            const SizedBox(height: 20),
            Text(
              'No watch history',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Videos you watch will appear here',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                _loadHistoryItems();
                setState(() {});
              },
              child: const Text('Load Sample History'),
            ),
          ],
        ),
      );
    }
    
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
        setState(() {
          _loadHistoryItems();
        });
      },
      child: Column(
        children: [
          _buildHistoryStats(),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: historyItems.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => _playVideo(historyItems[index]),
                  child: _buildHistoryItem(historyItems[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildHistoryStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.history,
              size: 24,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Watch history',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Videos you\'ve watched will appear here',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {
              _showClearHistoryDialog();
            },
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            child: Text(
              'Clear all',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildHistoryItem(HistoryItem item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail with duration and play button
          SizedBox(
            width: 160,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 160,
                  height: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[300],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: item.thumbnailUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[300],
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.error),
                      ),
                    ),
                  ),
                ),
                // Play button overlay
                Container(
                  width: 160,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
                // Duration badge
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      item.duration,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Video info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Title
                Text(
                  item.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                // Channel name
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        item.channelName,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Views and time
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      Text(
                        '${item.views} views',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                      const Text('•'),
                      Text(
                        item.uploadTime,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                // Watched time
                Text(
                  'Watched ${_formatTimeAgo(item.watchedAt)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          // More options button
          IconButton(
            icon: const Icon(Icons.more_vert, size: 20),
            onPressed: () {
              _showHistoryItemOptions(item);
            },
          ),
        ],
      ),
    );
  }
  
  String _formatTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inMinutes < 1) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '${weeks}w ago';
    } else {
      return DateFormat('MMM d, yyyy').format(date);
    }
  }
  
  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all watch history?'),
        content: const Text('This will remove all videos from your watch history across all devices.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                historyItems.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Watch history cleared'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
  
 void _showHistoryItemOptions(HistoryItem item) {
  final isTablet = MediaQuery.of(context).size.width >= 600;
  final isLargeScreen = MediaQuery.of(context).size.width >= 800;

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    isScrollControlled: isLargeScreen || isTablet,
    constraints: isLargeScreen
        ? BoxConstraints(
            maxWidth: 500,
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          )
        : null,
    builder: (context) {
      final screenWidth = MediaQuery.of(context).size.width;
      
      return SafeArea(
        child: Container(
          constraints: BoxConstraints(
            maxHeight: screenWidth < 600
                ? MediaQuery.of(context).size.height * 0.7
                : MediaQuery.of(context).size.height * 0.8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle for mobile
              if (!isTablet && !isLargeScreen) ...[
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    width: screenWidth * 0.15,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              
              // Title for tablet/desktop
              if (isTablet || isLargeScreen) ...[
                Padding(
                  padding: EdgeInsets.only(
                    top: 16,
                    left: 16,
                    right: 16,
                    bottom: screenWidth < 600 ? 8 : 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Options',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),
              ],
              
              // Options list with responsive layout
              Expanded(
                child: _buildOptionsList(item, screenWidth),
              ),
              
              // Cancel button for mobile
              if (!isTablet && !isLargeScreen) ...[
                const Divider(height: 1),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: screenWidth < 400 ? 16 : 20,
                      ),
                      shape: const RoundedRectangleBorder(),
                    ),
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildOptionsList(HistoryItem item, double screenWidth) {
  final bool isSmallScreen = screenWidth < 400;
  final double iconSize = isSmallScreen ? 20 : 24;
  final double textSize = isSmallScreen ? 14 : 16;
  final double itemHeight = isSmallScreen ? 52 : 56;
  
  return SingleChildScrollView(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Play actions section
        _buildResponsiveListTile(
          context: context,
          icon: Icons.play_arrow,
          title: 'Play now',
          onTap: () {
            Navigator.pop(context);
            _playVideo(item);
          },
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
        ),
        
        _buildResponsiveListTile(
          context: context,
          icon: Icons.playlist_play,
          title: 'Add to queue',
          onTap: () => Navigator.pop(context),
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
        ),
        
        _buildResponsiveListTile(
          context: context,
          icon: Icons.watch_later_outlined,
          title: 'Save to Watch later',
          onTap: () => Navigator.pop(context),
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
        ),
        
        _buildResponsiveListTile(
          context: context,
          icon: Icons.playlist_add,
          title: 'Save to playlist',
          onTap: () => Navigator.pop(context),
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
        ),
        
        // Divider with responsive height
        Container(
          height: screenWidth < 600 ? 8 : 12,
          color: Colors.grey[100],
        ),
        
        // Feedback section
        _buildResponsiveListTile(
          context: context,
          icon: Icons.not_interested,
          title: 'Not interested',
          onTap: () => Navigator.pop(context),
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
        ),
        
        _buildResponsiveListTile(
          context: context,
          icon: Icons.block,
          title: 'Don\'t recommend channel',
          onTap: () => Navigator.pop(context),
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
        ),
        
        // Divider with responsive height
        Container(
          height: screenWidth < 600 ? 8 : 12,
          color: Colors.grey[100],
        ),
        
        // Delete option
        _buildResponsiveListTile(
          context: context,
          icon: Icons.delete_outline,
          title: 'Remove from watch history',
          onTap: () {
            _removeFromHistory(item.id);
            Navigator.pop(context);
          },
          iconSize: iconSize,
          textSize: textSize,
          height: itemHeight,
          iconColor: Colors.red,
          textColor: Colors.red,
        ),
        
        // Extra spacing for bottom
        SizedBox(height: screenWidth < 600 ? 8 : 16),
      ],
    ),
  );
}

Widget _buildResponsiveListTile({
  required BuildContext context,
  required IconData icon,
  required String title,
  required VoidCallback onTap,
  required double iconSize,
  required double textSize,
  required double height,
  Color? iconColor,
  Color? textColor,
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final isWideScreen = screenWidth >= 600;
  
  return Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      splashColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      highlightColor: Theme.of(context).colorScheme.primary.withOpacity(0.05),
      child: Container(
        height: height,
        padding: EdgeInsets.symmetric(
          horizontal: isWideScreen ? 24 : 16,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: iconSize,
              color: iconColor ?? Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
            ),
            SizedBox(width: isWideScreen ? 20 : 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: textSize,
                  color: textColor ?? Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isWideScreen)
              Icon(
                Icons.chevron_right,
                size: iconSize,
                color: Colors.grey[400],
              ),
          ],
        ),
      ),
    ),
  );
}

// Alternative: Grid layout for tablets in landscape mode

  void _removeFromHistory(String id) {
    setState(() {
      historyItems.removeWhere((item) => item.id == id);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Removed from watch history'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Implement undo logic here
            _loadHistoryItems();
            setState(() {});
          },
        ),
      ),
    );
  }
  
  void _handlePopupMenuSelection(String value) {
    switch (value) {
      case 'clear_all':
        _showClearHistoryDialog();
        break;
      case 'pause_history':
        _showPauseHistoryDialog();
        break;
      case 'manage_history':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const HistorySettingsPage(),
          ),
        );
        break;
      case 'privacy':
        _showPrivacyDialog();
        break;
    }
  }
  
  void _showPauseHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pause watch history?'),
        content: const Text('When paused, videos you watch won\'t be added to your history. Your existing history will be saved.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Watch history paused'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Pause'),
          ),
        ],
      ),
    );
  }
  
  void _showPrivacyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Settings'),
        content: const Text('Manage your privacy settings for NebulaStream history and activity.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HistorySettingsPage(),
                ),
              );
            },
            child: const Text('Go to Settings'),
          ),
        ],
      ),
    );
  }
  
  void _filterHistory(String query) {
    // Implement search functionality
    _loadHistoryItems();
    if (query.isNotEmpty) {
      setState(() {
        historyItems = historyItems.where((item) {
          return item.title.toLowerCase().contains(query.toLowerCase()) ||
                 item.channelName.toLowerCase().contains(query.toLowerCase());
        }).toList();
      });
    } else {
      setState(() {
        _loadHistoryItems();
      });
    }
  }
}

class HistoryItem {
  final String id;
  final String title;
  final String channelName;
  final String thumbnailUrl;
  final String channelAvatar;
  final String duration;
  final String views;
  final String uploadTime;
  final DateTime watchedAt;
  final bool isWatched;
  final String videoId; // Add videoId field
  
  HistoryItem({
    required this.id,
    required this.title,
    required this.channelName,
    required this.thumbnailUrl,
    required this.channelAvatar,
    required this.duration,
    required this.views,
    required this.uploadTime,
    required this.watchedAt,
    required this.isWatched,
    required this.videoId, // Add to constructor
  });
}

// Video Player Screen
class VideoPlayerScreen extends StatefulWidget {
  final String videoId;
  final String title;
  final String channelName;
  
  const VideoPlayerScreen({
    super.key,
    required this.videoId,
    required this.title,
    required this.channelName, required videoTitle,
  });
  
  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  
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
      ),
    );
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.red,
            progressColors: const ProgressBarColors(
              playedColor: Colors.red,
              handleColor: Colors.red,
            ),
            onReady: () {
              print('Player is ready.');
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.channelName,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 16),
                    // Add more video details, comments, etc.
                    const Text(
                      'Video Description',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This is a sample video description. In a real NebulaStream app, this would contain the actual video description provided by the content creator.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Updated HistorySettingsPage without layout errors
class HistorySettingsPage extends StatelessWidget {
  const HistorySettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History settings'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Auto-delete section
            _buildSettingSection(
              context,
              title: 'Auto-delete',
              children: [
                _buildSettingTile(
                  context,
                  title: 'Auto-delete activity older than',
                  subtitle: '3 months',
                  onTap: () => _showAutoDeleteDialog(context),
                ),
              ],
            ),
            
            // Activity controls
            _buildSettingSection(
              context,
              title: 'Activity controls',
              children: [
                _buildSwitchTile(
                  context,
                  title: 'Web & App Activity',
                  subtitle: 'Saves your activity on Google sites and apps',
                  value: true,
                  onChanged: (value) {},
                ),
                _buildSwitchTile(
                  context,
                  title: 'NebulaStream History',
                  subtitle: 'Saves your NebulaStream watch history',
                  value: true,
                  onChanged: (value) {},
                ),
                _buildSwitchTile(
                  context,
                  title: 'Location History',
                  subtitle: 'Saves where you go with your devices',
                  value: false,
                  onChanged: (value) {},
                ),
              ],
            ),
            
            // Other settings
            _buildSettingSection(
              context,
              title: 'Other Google Activity',
              children: [
                _buildSettingTile(
                  context,
                  title: 'Delete activity by',
                  subtitle: 'Delete by date or product',
                  onTap: () {},
                ),
                _buildSettingTile(
                  context,
                  title: 'Download your data',
                  subtitle: 'Get a copy of your data',
                  onTap: () {},
                ),
              ],
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSettingSection(
    BuildContext context,
    {
      required String title,
      required List<Widget> children,
    }
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...children,
        const Divider(height: 1),
      ],
    );
  }
  
  Widget _buildSettingTile(
    BuildContext context,
    {
      required String title,
      required String subtitle,
      required VoidCallback onTap,
    }
  ) {
    return ListTile(
      title: Text(title),
      subtitle: Text(
        subtitle,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
  
  Widget _buildSwitchTile(
    BuildContext context,
    {
      required String title,
      required String subtitle,
      required bool value,
      required Function(bool) onChanged,
    }
  ) {
    return ListTile(
      title: Text(title),
      subtitle: Text(
        subtitle,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }
  
  void _showAutoDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Auto-delete activity older than'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              _buildAutoDeleteOption('3 months', true, () {
                Navigator.pop(context);
              }),
              _buildAutoDeleteOption('18 months', false, () {
                Navigator.pop(context);
              }),
              _buildAutoDeleteOption('36 months', false, () {
                Navigator.pop(context);
              }),
              _buildAutoDeleteOption('Keep until I delete manually', false, () {
                Navigator.pop(context);
              }),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildAutoDeleteOption(String text, bool selected, VoidCallback onTap) {
    return ListTile(
      title: Text(text),
      trailing: selected ? const Icon(Icons.check) : null,
      onTap: onTap,
    );
  }
}