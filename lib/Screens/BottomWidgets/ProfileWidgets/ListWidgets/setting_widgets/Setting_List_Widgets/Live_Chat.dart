import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChatSettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          'Live chat',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),

            // Live Chat Settings Section
            Container(
              color: Colors.black,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section Header
                 


                  // Hold for review
                  SettingItem(
                    title: 'Hold for review',
                    description:
                        'Potentially inappropriate messages will be held for review in your chat. Learn more.',
                    hasSwitch: true,
                    initialValue: true,
                    link: 'https://support.google.com/youtube/answer/7636736',
                  ),

                  Divider(height: 0, color: Colors.grey[800]),

                  // Top fans leaderboards
                  SettingItem(
                    title: 'Appear on top fans leaderboards',
                    description:
                        'You may be ranked in the top fans leaderboards as a viewer and earn experience points (XP) for your engagement. If you turn this off, you\'ll be removed from top fans leaderboards and your previous participation will be removed. Learn more.',
                    hasSwitch: true,
                    initialValue: true,
                    link: 'https://support.google.com/youtube/answer/12826205',
                  ),

                  Divider(height: 0, color: Colors.grey[800]),

                  // Super Chat celebrations
                  SettingItem(
                    title: 'Turn off Super Chat and Super Stickers celebrations',
                    description:
                        'Super Chat and Super Stickers purchase milestones will not be publicly announced in live chat. Learn more.',
                    hasSwitch: true,
                    initialValue: false,
                    link: 'https://support.google.com/youtube/answer/9277805',
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class SettingItem extends StatefulWidget {
  final String title;
  final String description;
  final bool hasSwitch;
  final bool initialValue;
  final String? link;

  const SettingItem({
    required this.title,
    required this.description,
    this.hasSwitch = false,
    this.initialValue = false,
    this.link,
  });

  @override
  _SettingItemState createState() => _SettingItemState();
}

class _SettingItemState extends State<SettingItem> {
  bool _isEnabled = false;

  @override
  void initState() {
    super.initState();
    _isEnabled = widget.initialValue;
  }

  Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    List<TextSpan> spans = [];

    // Split description by "Learn more"
    if (widget.description.contains("Learn more")) {
      final parts = widget.description.split("Learn more");
      spans.add(TextSpan(
        text: parts[0],
        style: TextStyle(fontSize: 14, color: Colors.grey[400], height: 1.4), // FIXED
      ));

      spans.add(
        TextSpan(
          text: "Learn more",
          style: TextStyle(
            fontSize: 14,
            color: Colors.blue,
            decoration: TextDecoration.underline,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              if (widget.link != null) {
                openLink(widget.link!);
              }
            },
        ),
      );
    } else {
      spans.add(TextSpan(
        text: widget.description,
        style: TextStyle(fontSize: 14, color: Colors.grey[400], height: 1.4), // FIXED
      ));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white, // FIXED
                  ),
                ),
                SizedBox(height: 8),

                // Rich text with clickable "Learn more"
                RichText(
                  text: TextSpan(children: spans),
                ),
              ],
            ),
          ),
          if (widget.hasSwitch)
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Switch(
                value: _isEnabled,
                onChanged: (value) {
                  setState(() {
                    _isEnabled = value;
                  });
                },
                activeColor: Colors.blue,
              ),
            ),
        ],
      ),
    );
  }
}
