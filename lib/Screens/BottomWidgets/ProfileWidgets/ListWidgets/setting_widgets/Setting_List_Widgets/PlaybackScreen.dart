import 'package:flutter/material.dart';

class PlaybacksScreen extends StatefulWidget {
  const PlaybacksScreen({super.key});

  @override
  State<PlaybacksScreen> createState() => _PlaybacksScreenState();
}

class _PlaybacksScreenState extends State<PlaybacksScreen> {
  // Settings state
  bool _autoplayEnabled = true;
  int _doubleTapSeekSeconds = 10;
  bool _zoomToFillEnabled = true;

  // Available seek durations
  final List<int> _seekDurations = [5, 10, 15, 20, 30];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Playback',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Autoplay next video
          _buildSettingItem(
            title: 'Autoplay next video',
            description: 'When autoplay is enabled, a suggested video will automatically play next.',
            trailing: Switch(
              value: _autoplayEnabled,
              onChanged: (value) {
                setState(() {
                  _autoplayEnabled = value;
                });
              },
              activeColor: Colors.red,
              activeTrackColor: Colors.red.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),

          // Double-tap to seek
          _buildSettingItem(
            title: 'Double-tap to seek',
            description: '',
            trailing: Container(
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _doubleTapSeekSeconds,
                  onChanged: (value) {
                    setState(() {
                      _doubleTapSeekSeconds = value!;
                    });
                  },
                  items: _seekDurations.map((seconds) {
                    return DropdownMenuItem<int>(
                      value: seconds,
                      child: Text(
                        '$seconds seconds',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    );
                  }).toList(),
                  dropdownColor: Colors.grey[900],
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Text(
              '$_doubleTapSeekSeconds seconds',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Zoom to fill screen
          _buildSettingItem(
            title: 'Zoom to fill screen',
            description: 'Always zoom so that videos fill the screen in full screen',
            trailing: Switch(
              value: _zoomToFillEnabled,
              onChanged: (value) {
                setState(() {
                  _zoomToFillEnabled = value;
                });
              },
              activeColor: Colors.red,
              activeTrackColor: Colors.red.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required String description,
    required Widget trailing,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            trailing,
          ],
        ),
      ],
    );
  }
}