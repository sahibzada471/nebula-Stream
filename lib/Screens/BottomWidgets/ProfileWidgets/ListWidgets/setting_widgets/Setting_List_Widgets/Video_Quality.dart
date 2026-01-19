import 'package:flutter/material.dart';

class VideoQualityScreen extends StatefulWidget {
  const VideoQualityScreen({super.key});

  @override
  State<VideoQualityScreen> createState() => _VideoQualityScreenState();
}

class _VideoQualityScreenState extends State<VideoQualityScreen> {
  // Quality options
  final List<QualityOption> _mobileOptions = [
    QualityOption(
      value: 'auto',
      title: 'Auto (recommended)',
      description: 'Adjusts to give you the best experience for your conditions',
    ),
    QualityOption(
      value: 'high',
      title: 'Higher picture quality',
      description: 'Uses more data',
    ),
    QualityOption(
      value: 'saver',
      title: 'Data saver',
      description: 'Lower picture quality',
    ),
  ];

  final List<QualityOption> _wifiOptions = [
    QualityOption(
      value: 'auto',
      title: 'Auto (recommended)',
      description: 'Adjusts to give you the best experience for your conditions',
    ),
    QualityOption(
      value: 'high',
      title: 'Higher picture quality',
      description: 'Uses more data',
    ),
    QualityOption(
      value: 'saver',
      title: 'Data saver',
      description: 'Lower picture quality',
    ),
  ];

  String _selectedMobileQuality = 'auto';
  String _selectedWifiQuality = 'auto';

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
          'Video quality preferences',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App version
              
              // Description text
              const Text(
                'Select your default streaming quality for all videos. You can change streaming quality in player options for single videos.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),

              // Mobile Networks section
              _buildNetworkSection(
                title: 'VIDEO QUALITY ON MOBILE NETWORKS',
                options: _mobileOptions,
                selectedValue: _selectedMobileQuality,
                onChanged: (value) {
                  setState(() {
                    _selectedMobileQuality = value;
                  });
                },
              ),
              const SizedBox(height: 32),

              // Wi-Fi section
              _buildNetworkSection(
                title: 'VIDEO QUALITY ON Wi-Fi',
                options: _wifiOptions,
                selectedValue: _selectedWifiQuality,
                onChanged: (value) {
                  setState(() {
                    _selectedWifiQuality = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNetworkSection({
    required String title,
    required List<QualityOption> options,
    required String selectedValue,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(
          title,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),

        // Quality options
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: options.map((option) {
              return _buildQualityOption(
                option: option,
                isSelected: selectedValue == option.value,
                onTap: () => onChanged(option.value),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildQualityOption({
    required QualityOption option,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[800]!,
            width: 0.5,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Radio button
                Container(
                  width: 20,
                  height: 20,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.red : Colors.grey[600]!,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Container(
                          margin: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 16),

                // Title and description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        option.description,
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QualityOption {
  final String value;
  final String title;
  final String description;

  QualityOption({
    required this.value,
    required this.title,
    required this.description,
  });
}