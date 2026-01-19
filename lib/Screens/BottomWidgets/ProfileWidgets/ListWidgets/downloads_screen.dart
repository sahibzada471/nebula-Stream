import 'package:flutter/material.dart';

class DownloadsContent extends StatefulWidget {
  const DownloadsContent({super.key});

  @override
  State<DownloadsContent> createState() => _DownloadsContentState();
}

class _DownloadsContentState extends State<DownloadsContent> {
  // Sample download data
  final List<DownloadItem> _downloadItems = [
    DownloadItem(
      title: 'Complete Flutter Course',
      channel: 'Flutter University',
      progress: 1.0,
      status: 'Completed',
      thumbnail: 'https://picsum.photos/200/112?random=11',
    ),
    DownloadItem(
      title: 'Dart Programming Basics',
      channel: 'Dart Masters',
      progress: 0.75,
      status: 'Downloading...',
      thumbnail: 'https://picsum.photos/200/112?random=12',
    ),
    DownloadItem(
      title: 'UI/UX Design Principles',
      channel: 'Design Pro',
      progress: 0.0,
      status: 'Queued',
      thumbnail: 'https://picsum.photos/200/112?random=13',
    ),
    DownloadItem(
      title: 'Advanced Animation Techniques',
      channel: 'Animation Masters',
      progress: 0.5,
      status: 'Downloading...',
      thumbnail: 'https://picsum.photos/200/112?random=14',
    ),
  ];

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Delete download?',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete "${_downloadItems[index].title}"?',
            style: const TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'CANCEL',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () {
                _deleteDownloadItem(index);
                Navigator.of(context).pop();
                _showDeleteSnackbar(_downloadItems[index].title);
              },
              child: const Text(
                'DELETE',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _deleteDownloadItem(int index) {
    setState(() {
    });
  }

  void _showDeleteSnackbar(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"$title" deleted successfully'),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.white,
          onPressed: () {
            // You can implement undo functionality here if needed
          },
        ),
      ),
    );
  }

  void _showMoreOptions(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showDeleteDialog(index);
                },
              ),
              ListTile(
                leading: const Icon(Icons.info, color: Colors.white),
                title: const Text(
                  'Info',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showVideoInfo(_downloadItems[index]);
                },
              ),
              ListTile(
                leading: const Icon(Icons.pause_circle_outline, color: Colors.white),
                title: const Text(
                  'Puse',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _shareVideo(_downloadItems[index].title);
                },
              ),
              const SizedBox(height: 8),
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'CANCEL',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  void _showVideoInfo(DownloadItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Video Info',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Title: ${item.title}',
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Channel: ${item.channel}',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text(
                'Status: ${item.status}',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text(
                'Progress: ${(item.progress * 100).toStringAsFixed(0)}%',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'CLOSE',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        );
      },
    );
  }

  void _shareVideo(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: $title'),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen = MediaQuery.of(context).size.width > 600;
    
    return Column(
      children: [
        _buildDownloadHeader(isLargeScreen),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: _downloadItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return _buildDownloadItem(
                title: item.title,
                channel: item.channel,
                progress: item.progress,
                status: item.status,
                thumbnail: item.thumbnail,
                isLargeScreen: isLargeScreen,
                index: index,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildDownloadHeader(bool isLargeScreen) {
    return Container(
      padding: EdgeInsets.all(isLargeScreen ? 24 : 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[800]!)),
      ),
      child: Row(
        children: [
          const Spacer(),
          Text(
            '${_downloadItems.length} downloads • 3.2 GB of 15 GB used',
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: isLargeScreen ? 14 : 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadItem({
    required String title,
    required String channel,
    required double progress,
    required String status,
    required String thumbnail,
    required bool isLargeScreen,
    required int index,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              thumbnail,
              width: isLargeScreen ? 140 : 120,
              height: isLargeScreen ? 80 : 68,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                const SizedBox(height: 4),
                Text(
                  channel,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[700],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    progress == 1.0 ? Colors.green : Colors.blue,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, size: 20, color: Colors.white),
            onPressed: () => _showMoreOptions(context, index),
          ),
        ],
      ),
    );
  }
}

class DownloadItem {
  final String title;
  final String channel;
  final double progress;
  final String status;
  final String thumbnail;

  DownloadItem({
    required this.title,
    required this.channel,
    required this.progress,
    required this.status,
    required this.thumbnail,
  });
}