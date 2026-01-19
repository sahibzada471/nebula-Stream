import 'package:flutter/material.dart';

class AccessibilityScreen extends StatefulWidget {
  @override
  _AccessibilityScreenState createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  bool _displayAccessibilityControls = true;
  String _hidePlayerControls = 'Never';
  bool _rotateShorts = false;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text(
            'Accessibility',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 1,
          shadowColor: Colors.white,
        ),
        body: ListView(
          children: [
            _buildSwitchSetting(
              title: 'Accessibility player',
              subtitle: 'Display accessibility controls in the player',
              value: _displayAccessibilityControls,
              onChanged: (value) {
                setState(() {
                  _displayAccessibilityControls = value;
                });
              },
            ),

            Divider(height: 0, thickness: 1, color: Colors.grey[800]),

            if (_displayAccessibilityControls) ...[
              _buildDropdownSetting(
                title: 'Hide player controls',
                subtitle: _hidePlayerControls,
                value: _hidePlayerControls,
                options: [
                  'Never',
                  'After 3 seconds',
                  'After 5 seconds',
                  'After 10 seconds',
                  'Always'
                ],
                onChanged: (value) {
                  setState(() {
                    _hidePlayerControls = value!;
                  });
                },
              ),
              Divider(height: 0, thickness: 1, color: Colors.grey[800]),
            ],

            _buildSwitchSetting(
              title: 'Rotate Shorts',
              subtitle: 'Automatically rotate Shorts videos when device is rotated',
              value: _rotateShorts,
              onChanged: (value) {
                setState(() {
                  _rotateShorts = value;
                });
              },
            ),

            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchSetting({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      color: Colors.black,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white, // FIXED
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[400], // FIXED
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.blue,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownSetting({
    required String title,
    required String subtitle,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      color: Colors.black,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white, // FIXED
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.blue, // Highlight
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          DropdownButton<String>(
            value: value,
            onChanged: onChanged,
            underline: Container(),
            dropdownColor: Colors.grey[900], // FIXED DARK THEME
            icon: Icon(
              Icons.arrow_drop_down,
              color: Colors.white, // FIXED
            ),
            items: options.map<DropdownMenuItem<String>>((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white, // FIXED
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
