import 'package:flutter/material.dart';

class GeneralSettingsScreen extends StatefulWidget {
  const GeneralSettingsScreen({super.key});

  @override
  State<GeneralSettingsScreen> createState() => _GeneralSettingsScreenState();
}

class _GeneralSettingsScreenState extends State<GeneralSettingsScreen> {
  String selectedTheme = 'Dark theme';
  bool playbackInFeeds = true;
  String voiceSearchLanguage = 'Default';
  String location = 'Pakistan';
  bool restrictedMode = false;
  bool statsForNerds = false;
  bool earnBadges = true;

  final List<String> languages = [
    'Default',
    'English',
    'Spanish',
    'Chinese (Simplified)',
    'Hindi',
    'Arabic',
    'Portuguese',
    'Bengali',
    'Russian',
    'Japanese',
    'Punjabi',
    'German',
    'Javanese',
    'Wu Chinese',
    'Malay',
    'Telugu',
    'Vietnamese',
    'Korean',
    'French',
    'Marathi',
    'Tamil',
    'Urdu',
    'Italian',
    'Turkish',
    'Gujarati',
    'Polish',
    'Ukrainian',
    'Persian',
    'Xiang Chinese',
    'Malayalam',
    'Hakka',
    'Kannada',
    'Oriya',
    'Sunda',
    'Romanian',
    'Bhojpuri',
    'Azerbaijani',
    'Maithili',
    'Hausa',
    'Burmese',
    'Serbo-Croatian',
    'Gan Chinese',
    'Awadhi',
    'Thai',
    'Dutch',
    'Yoruba',
    'Sindhi',
    'Pashto',
    'Amharic',
    'Fula',
    'Oromo',
    'Igbo',
    'Indonesian',
    'Tagalog',
    'Nepali',
    'Assamese',
    'Sinhala',
    'Khmer',
    'Turkmen',
    'Zhuang',
    'Somali',
    'Uzbek',
    'Kurdish',
    'Lao',
    'Cebuano',
    'Slovak',
    'Hmong',
    'Hiligaynon',
    'Greek',
    'Czech',
    'Swedish',
    'Hungarian',
    'Chittagonian',
    'Deccan',
    'Min Nan Chinese',
    'Uyghur',
    'Sylheti',
    'Zulu',
    'Tatar',
    'Kinyarwanda',
    'Hebrew',
    'Portuguese (Brazil)',
    'Catalan',
    'Finnish',
    'Swahili',
    'Norwegian',
    'Danish',
    'Bulgarian',
    'Armenian',
    'Georgian',
    'Albanian',
    'Macedonian',
    'Mongolian',
    'Belarusian',
    'Kazakh',
    'Kyrgyz',
    'Tajik',
    'Turkmen',
    'Afrikaans',
    'Malagasy',
    'Hawaiian',
    'Samoan',
    'Tongan',
    'Fijian',
    'Maori',
    'Tahitian',
    'Inuktitut',
    'Greenlandic',
    'Yiddish',
    'Luxembourgish',
    'Esperanto'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'General',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView(
        children: [
          // Appearance Section
          _buildSectionWithDescription(
            title: 'Appearance',
            description: 'Choose your light or dark theme preference',
            child: _buildDropdownButton(
              value: selectedTheme,
              items: const ['Dark theme', 'Light theme', 'Use device theme'],
              onChanged: (value) {
                setState(() {
                  selectedTheme = value!;
                });
              },
            ),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Playback in feeds Section
          _buildSectionWithDescription(
            title: 'Playback in feeds',
            description: 'Choose whether videos play as you browse',
            child: Switch(
              value: playbackInFeeds,
              onChanged: (value) {
                setState(() {
                  playbackInFeeds = value;
                });
              },
              activeColor: Colors.red,
            ),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Voice search language Section
          _buildSectionWithDescription(
            title: 'Voice search language',
            description: voiceSearchLanguage,
            child: _buildLanguageDropdownButton(),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Location Section
          _buildSectionWithDescription(
            title: 'Location',
            description: location,
            child: _buildDropdownButton(
              value: location,
              items: const ['Pakistan', 'United States', 'United Kingdom', 'India', 'Canada', 'Australia', 'Germany', 'France', 'Japan', 'China'],
              onChanged: (value) {
                setState(() {
                  location = value!;
                });
              },
            ),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Restricted Mode Section
          _buildSectionWithDescription(
            title: 'Restricted Mode',
            description: 'This helps hide potentially mature videos. No filter is 100% accurate. This setting only applies to this app on this device',
            child: Switch(
              value: restrictedMode,
              onChanged: (value) {
                setState(() {
                  restrictedMode = value;
                });
              },
              activeColor: Colors.red,
            ),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Enable stats for nerds Section
          _buildSectionWithDescription(
            title: 'Enable stats for nerds',
            description: '',
            child: Switch(
              value: statsForNerds,
              onChanged: (value) {
                setState(() {
                  statsForNerds = value;
                });
              },
              activeColor: Colors.red,
            ),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Earn badges Section
          _buildSectionWithDescription(
            title: 'Earn badges',
            description: 'Receive badges across all NebulaStream apps',
            child: Switch(
              value: earnBadges,
              onChanged: (value) {
                setState(() {
                  earnBadges = value;
                });
              },
              activeColor: Colors.red,
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionWithDescription({
    required String title,
    required String description,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    if (description.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          description,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              child,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageDropdownButton() {
    return DropdownButton<String>(
      value: voiceSearchLanguage,
      icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
      iconSize: 24,
      elevation: 16,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      dropdownColor: Colors.grey[900],
      underline: Container(
        height: 0,
      ),
      onChanged: (String? newValue) {
        setState(() {
          voiceSearchLanguage = newValue!;
        });
      },
      items: languages.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 200),
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDropdownButton({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButton<String>(
      value: value,
      icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
      iconSize: 24,
      elevation: 16,
      style: const TextStyle(color: Colors.white),
      dropdownColor: Colors.grey[900],
      underline: Container(
        height: 0,
      ),
      onChanged: onChanged,
      items: items.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        );
      }).toList(),
    );
  }
}