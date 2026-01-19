import 'package:flutter/material.dart';

class DataSavingScreen extends StatefulWidget {
  const DataSavingScreen({super.key});

  @override
  State<DataSavingScreen> createState() => _DataSavingScreenState();
}

class _DataSavingScreenState extends State<DataSavingScreen> {
  // Current time for the top bar

  // Data saving settings state
  bool _dataSavingModeEnabled = true;
  bool _reduceVideoQuality = true;
  bool _reduceDownloadQuality = true;
  bool _reduceSmartDownloadsQuality = true;
  bool _onlyDownloadOverWifi = true;
  bool _uploadOverWifiOnly = true;
  bool _mutedPlaybackOverWifiOnly = true;
  bool _selectQualityForEveryVideo = false;
  bool _mobileDataUsageReminder = true;

  // For resetting to default
  final Map<String, bool> _defaultSettings = {
    'dataSavingMode': true,
    'reduceVideoQuality': true,
    'reduceDownloadQuality': true,
    'reduceSmartDownloadsQuality': true,
    'onlyDownloadOverWifi': true,
    'uploadOverWifiOnly': true,
    'mutedPlaybackOverWifiOnly': true,
    'selectQualityForEveryVideo': false,
    'mobileDataUsageReminder': true,
  };

  @override
  void initState() {
    super.initState();
    // Simulate current time
    _updateTime();
  }

  void _updateTime() {
    setState(() {
    });
  }

  void _resetToDefaults() {
    setState(() {
      _dataSavingModeEnabled = _defaultSettings['dataSavingMode']!;
      _reduceVideoQuality = _defaultSettings['reduceVideoQuality']!;
      _reduceDownloadQuality = _defaultSettings['reduceDownloadQuality']!;
      _reduceSmartDownloadsQuality = _defaultSettings['reduceSmartDownloadsQuality']!;
      _onlyDownloadOverWifi = _defaultSettings['onlyDownloadOverWifi']!;
      _uploadOverWifiOnly = _defaultSettings['uploadOverWifiOnly']!;
      _mutedPlaybackOverWifiOnly = _defaultSettings['mutedPlaybackOverWifiOnly']!;
      _selectQualityForEveryVideo = _defaultSettings['selectQualityForEveryVideo']!;
      _mobileDataUsageReminder = _defaultSettings['mobileDataUsageReminder']!;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reset to default settings'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Status bar area
         SizedBox(height: 10,),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'Data saving',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Data-saving mode section
                  _buildSection(
                    title: 'Data-saving mode',
                    description: 'Automatically adjusts settings to save mobile data',
                    isEnabled: _dataSavingModeEnabled,
                    onChanged: (value) {
                      setState(() {
                        _dataSavingModeEnabled = value;
                        if (value) {
                          // Enable all data saving options when mode is enabled
                          _reduceVideoQuality = true;
                          _reduceDownloadQuality = true;
                          _reduceSmartDownloadsQuality = true;
                          _onlyDownloadOverWifi = true;
                          _uploadOverWifiOnly = true;
                          _mutedPlaybackOverWifiOnly = true;
                          _mobileDataUsageReminder = true;
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 32),

                  // Default settings section
                  _buildSectionTitle('Default settings'),
                  const SizedBox(height: 16),

                  // Reduce video quality
                  _buildSettingSwitch(
                    title: 'Reduce video quality',
                    value: _reduceVideoQuality,
                    onChanged: (value) {
                      setState(() {
                        _reduceVideoQuality = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Reduce download quality
                  _buildSettingSwitch(
                    title: 'Reduce download quality',
                    value: _reduceDownloadQuality,
                    onChanged: (value) {
                      setState(() {
                        _reduceDownloadQuality = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Reduce smart downloads quality
                  _buildSettingSwitch(
                    title: 'Reduce smart downloads quality',
                    value: _reduceSmartDownloadsQuality,
                    onChanged: (value) {
                      setState(() {
                        _reduceSmartDownloadsQuality = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Only download over Wi-Fi
                  _buildSettingSwitch(
                    title: 'Only download over Wi-Fi and unrestricted mobile data',
                    value: _onlyDownloadOverWifi,
                    onChanged: (value) {
                      setState(() {
                        _onlyDownloadOverWifi = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Upload over Wi-Fi only
                  _buildSettingSwitch(
                    title: 'Upload over Wi-Fi only',
                    value: _uploadOverWifiOnly,
                    onChanged: (value) {
                      setState(() {
                        _uploadOverWifiOnly = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Muted playback in feeds
                  _buildSettingSwitch(
                    title: 'Muted playback in feeds over Wi-Fi only',
                    value: _mutedPlaybackOverWifiOnly,
                    onChanged: (value) {
                      setState(() {
                        _mutedPlaybackOverWifiOnly = value;
                      });
                    },
                  ),
                  const SizedBox(height: 32),

                  // Data monitoring and control section
                  _buildSectionTitle('Data monitoring and control'),
                  const SizedBox(height: 16),

                  // Select quality for every video
                  _buildSettingSwitch(
                    title: 'Select quality for every video',
                    value: _selectQualityForEveryVideo,
                    onChanged: (value) {
                      setState(() {
                        _selectQualityForEveryVideo = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Mobile data usage reminder
                  _buildSettingSwitch(
                    title: 'Mobile data usage reminder',
                    value: _mobileDataUsageReminder,
                    onChanged: (value) {
                      setState(() {
                        _mobileDataUsageReminder = value;
                      });
                    },
                  ),
                  const SizedBox(height: 40),

                  // Reset button
                  Center(
                    child: ElevatedButton(
                      onPressed: _resetToDefaults,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[900],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Reset to defaults'),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
    required bool isEnabled,
    required ValueChanged<bool> onChanged,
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
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: isEnabled,
              onChanged: onChanged,
              activeColor: Colors.blue,
              activeTrackColor: Colors.blue.withOpacity(0.5),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.grey[400],
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildSettingSwitch({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.blue,
          activeTrackColor: Colors.blue.withOpacity(0.5),
        ),
      ],
    );
  }
}