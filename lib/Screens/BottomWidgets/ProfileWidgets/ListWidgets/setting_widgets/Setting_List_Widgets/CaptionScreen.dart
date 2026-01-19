import 'package:flutter/material.dart';

class CaptionsScreen extends StatefulWidget {
  const CaptionsScreen({super.key});

  @override
  State<CaptionsScreen> createState() => _CaptionsScreenState();
}

class _CaptionsScreenState extends State<CaptionsScreen> {
  // Captions state
  bool _captionsEnabled = true;
  bool _alwaysShowCaptions = false;
  bool _largeText = false;
  bool _highContrastText = false;
  String _selectedLanguage = 'English (auto-generated)';
  String _selectedOpacity = '75%';
  String _selectedTextSize = 'Medium';
  String _selectedFontFamily = 'Default';
  String _selectedTextColor = 'White';
  String _selectedBackgroundColor = 'Black';
  String _selectedWindowColor = 'Black';
  String _selectedCharacterEdgeStyle = 'None';

  // Language options
  final List<String> _languages = [
    'English (auto-generated)',
    'English',
    'Spanish',
    'French',
    'German',
    'Japanese',
    'Korean',
    'Chinese',
    'Hindi',
    'Arabic',
    'Russian',
  ];

  // Opacity options
  final List<String> _opacities = ['25%', '50%', '75%', '100%'];

  // Text size options
  final List<String> _textSizes = ['Small', 'Medium', 'Large', 'Extra Large'];

  // Font family options
  final List<String> _fontFamilies = [
    'Default',
    'Sans Serif',
    'Serif',
    'Monospace',
    'Cursive',
  ];

  // Color options
  final List<String> _colors = [
    'White',
    'Black',
    'Red',
    'Yellow',
    'Green',
    'Cyan',
    'Blue',
    'Magenta',
  ];

  // Character edge styles
  final List<String> _edgeStyles = [
    'None',
    'Raised',
    'Depressed',
    'Outline',
    'Drop shadow',
  ];

  // Preview text for captions
  final String _previewText = "This is how your captions will look";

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
          'Captions',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Captions toggle
            _buildSectionHeader('CAPTIONS'),
            _buildSwitchSetting(
              title: 'Captions',
              value: _captionsEnabled,
              onChanged: (value) {
                setState(() {
                  _captionsEnabled = value;
                });
              },
            ),
            const SizedBox(height: 24),

            // Language selection
            _buildSectionHeader('LANGUAGE'),
            _buildDropdownSetting(
              title: 'Subtitle/CC',
              value: _selectedLanguage,
              options: _languages,
              onChanged: (value) {
                setState(() {
                  _selectedLanguage = value!;
                });
              },
            ),
            const SizedBox(height: 24),

            // Caption appearance
            _buildSectionHeader('APPEARANCE'),
            
            // Preview area
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _getBackgroundColor(),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  _previewText,
                  style: TextStyle(
                    fontSize: _getTextSize(),
                    color: _getTextColor(),
                    fontFamily: _getFontFamily(),
                    fontWeight: FontWeight.normal,
                    backgroundColor: _getBackgroundColor() != Colors.transparent 
                        ? Colors.transparent 
                        : _getWindowColor(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Always show captions toggle
            _buildSwitchSetting(
              title: 'Always show captions',
              value: _alwaysShowCaptions,
              onChanged: (value) {
                setState(() {
                  _alwaysShowCaptions = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // Text appearance settings
            _buildDropdownSetting(
              title: 'Text size',
              value: _selectedTextSize,
              options: _textSizes,
              onChanged: (value) {
                setState(() {
                  _selectedTextSize = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            _buildDropdownSetting(
              title: 'Font family',
              value: _selectedFontFamily,
              options: _fontFamilies,
              onChanged: (value) {
                setState(() {
                  _selectedFontFamily = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            _buildDropdownSetting(
              title: 'Text color',
              value: _selectedTextColor,
              options: _colors,
              onChanged: (value) {
                setState(() {
                  _selectedTextColor = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            // Advanced text options
            _buildSwitchSetting(
              title: 'Large text',
              value: _largeText,
              onChanged: (value) {
                setState(() {
                  _largeText = value;
                });
              },
            ),
            const SizedBox(height: 16),

            _buildSwitchSetting(
              title: 'High contrast text',
              value: _highContrastText,
              onChanged: (value) {
                setState(() {
                  _highContrastText = value;
                });
              },
            ),
            const SizedBox(height: 24),

            // Background settings
            _buildSectionHeader('BACKGROUND'),
            _buildDropdownSetting(
              title: 'Background color',
              value: _selectedBackgroundColor,
              options: _colors,
              onChanged: (value) {
                setState(() {
                  _selectedBackgroundColor = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            _buildDropdownSetting(
              title: 'Background opacity',
              value: _selectedOpacity,
              options: _opacities,
              onChanged: (value) {
                setState(() {
                  _selectedOpacity = value!;
                });
              },
            ),
            const SizedBox(height: 24),

            // Window settings
            _buildSectionHeader('WINDOW'),
            _buildDropdownSetting(
              title: 'Window color',
              value: _selectedWindowColor,
              options: _colors,
              onChanged: (value) {
                setState(() {
                  _selectedWindowColor = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            _buildDropdownSetting(
              title: 'Window opacity',
              value: _selectedOpacity,
              options: _opacities,
              onChanged: (value) {
                setState(() {
                  _selectedOpacity = value!;
                });
              },
            ),
            const SizedBox(height: 24),

            // Character edge style
            _buildSectionHeader('CHARACTER EDGE STYLE'),
            _buildDropdownSetting(
              title: 'Edge style',
              value: _selectedCharacterEdgeStyle,
              options: _edgeStyles,
              onChanged: (value) {
                setState(() {
                  _selectedCharacterEdgeStyle = value!;
                });
              },
            ),
            const SizedBox(height: 32),

            // Reset button
            Center(
              child: ElevatedButton(
                onPressed: _resetToDefaults,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[900],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: const Text('Reset to defaults'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey[500],
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSwitchSetting({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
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

  Widget _buildDropdownSetting({
    required String title,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              onChanged: onChanged,
              items: options.map((option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(
                    option,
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
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }

  // Helper methods for preview
  double _getTextSize() {
    switch (_selectedTextSize) {
      case 'Small':
        return 14;
      case 'Medium':
        return 16;
      case 'Large':
        return 18;
      case 'Extra Large':
        return 20;
      default:
        return 16;
    }
  }

  Color _getTextColor() {
    switch (_selectedTextColor) {
      case 'White':
        return Colors.white;
      case 'Black':
        return Colors.black;
      case 'Red':
        return Colors.red;
      case 'Yellow':
        return Colors.yellow;
      case 'Green':
        return Colors.green;
      case 'Cyan':
        return Colors.cyan;
      case 'Blue':
        return Colors.blue;
      case 'Magenta':
        return Colors.purple;
      default:
        return Colors.white;
    }
  }

  Color _getBackgroundColor() {
    switch (_selectedBackgroundColor) {
      case 'White':
        return Colors.white.withOpacity(_getOpacityValue());
      case 'Black':
        return Colors.black.withOpacity(_getOpacityValue());
      case 'Red':
        return Colors.red.withOpacity(_getOpacityValue());
      case 'Yellow':
        return Colors.yellow.withOpacity(_getOpacityValue());
      case 'Green':
        return Colors.green.withOpacity(_getOpacityValue());
      case 'Cyan':
        return Colors.cyan.withOpacity(_getOpacityValue());
      case 'Blue':
        return Colors.blue.withOpacity(_getOpacityValue());
      case 'Magenta':
        return Colors.purple.withOpacity(_getOpacityValue());
      default:
        return Colors.transparent;
    }
  }

  Color _getWindowColor() {
    switch (_selectedWindowColor) {
      case 'White':
        return Colors.white.withOpacity(_getOpacityValue());
      case 'Black':
        return Colors.black.withOpacity(_getOpacityValue());
      case 'Red':
        return Colors.red.withOpacity(_getOpacityValue());
      case 'Yellow':
        return Colors.yellow.withOpacity(_getOpacityValue());
      case 'Green':
        return Colors.green.withOpacity(_getOpacityValue());
      case 'Cyan':
        return Colors.cyan.withOpacity(_getOpacityValue());
      case 'Blue':
        return Colors.blue.withOpacity(_getOpacityValue());
      case 'Magenta':
        return Colors.purple.withOpacity(_getOpacityValue());
      default:
        return Colors.transparent;
    }
  }

  double _getOpacityValue() {
    switch (_selectedOpacity) {
      case '25%':
        return 0.25;
      case '50%':
        return 0.5;
      case '75%':
        return 0.75;
      case '100%':
        return 1.0;
      default:
        return 0.75;
    }
  }

  String _getFontFamily() {
    switch (_selectedFontFamily) {
      case 'Sans Serif':
        return 'Roboto';
      case 'Serif':
        return 'Times New Roman';
      case 'Monospace':
        return 'Courier New';
      case 'Cursive':
        return 'Dancing Script';
      default:
        return '';
    }
  }

  void _resetToDefaults() {
    setState(() {
      _captionsEnabled = true;
      _alwaysShowCaptions = false;
      _largeText = false;
      _highContrastText = false;
      _selectedLanguage = 'English (auto-generated)';
      _selectedOpacity = '75%';
      _selectedTextSize = 'Medium';
      _selectedFontFamily = 'Default';
      _selectedTextColor = 'White';
      _selectedBackgroundColor = 'Black';
      _selectedWindowColor = 'Black';
      _selectedCharacterEdgeStyle = 'None';
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Captions reset to default settings'),
        backgroundColor: Colors.green,
      ),
    );
  }
}