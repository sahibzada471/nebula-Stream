import 'package:flutter/material.dart';
import 'package:nebule_stream/Screens/BottomWidgets/ProfileWidgets/ListWidgets/setting_widgets/Setting_List_Widgets/Accessibility.dart';

import 'Setting_List_Widgets/About_Sccreen.dart';
import 'Setting_List_Widgets/CaptionScreen.dart';
import 'Setting_List_Widgets/Data_Saving.dart';
import 'Setting_List_Widgets/Live_Chat.dart';
import 'Setting_List_Widgets/Notif.Screen.dart';
import 'Setting_List_Widgets/PlaybackScreen.dart';
import 'Setting_List_Widgets/Time_Man.dart';
import 'Setting_List_Widgets/Video_Quality.dart';
import 'Setting_List_Widgets/gen_settings.dart';
import 'Setting_List_Widgets/language_screen.dart';
import 'Setting_List_Widgets/mang_history.dart';
import 'Setting_List_Widgets/switch_account.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Settings',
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
          // Account Section (from 22.jpg)
          _buildSectionHeader('Account'),
          _buildSettingsItem(
            icon: Icons.settings,
            title: 'General',
            subtitle: 'Account settings and preferences',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const GeneralSettingsScreen(),
              ),
            ),
          ),
          // Update the Switch Account item in the ListView
_buildSettingsItem(
  icon: Icons.switch_account,
  title: 'Switch account',
  subtitle: 'Change or add accounts',
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const SwitchAccountScreen(),
    ),
  ),
),
          _buildSettingsItem(
            icon: Icons.family_restroom,
            title: 'Family Center',
            subtitle: 'Manage family sharing and controls',
            onTap: () => _navigateToSubScreen(context, 'Family Center'),
          ),
          _buildSettingsItem(
            icon: Icons.language,
            title: 'Languages',
            subtitle: 'App language and content language',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LanguageScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.timer,
            title: 'Time management',
            subtitle: 'Reminders and screen time limits',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => TimeManagementScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: 'Manage your notifications',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.card_membership,
            title: 'Purchases and memberships',
            subtitle: 'Manage subscriptions and purchases',
            onTap: () => _navigateToSubScreen(context, 'Purchases & Memberships'),
          ),
          _buildSettingsItem(
            icon: Icons.payment,
            title: 'Billing & payments',
            subtitle: 'Payment methods and billing history',
            onTap: () => _navigateToSubScreen(context, 'Billing & Payments'),
          ),
          _buildSettingsItem(
            icon: Icons.history,
            title: 'Manage all history',
            subtitle: 'Watch, search, and comment history',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => YouTubeHistoryUI(),)),
          ),
          _buildSettingsItem(
            icon: Icons.data_usage,
            title: 'Your data in NebulaStream',
            subtitle: 'Data and privacy settings',
            onTap: () => _navigateToSubScreen(context, 'Your Data'),
          ),
          _buildSettingsItem(
            icon: Icons.privacy_tip,
            title: 'Privacy',
            subtitle: 'Privacy controls and settings',
            onTap: () => _navigateToSubScreen(context, 'Privacy Settings'),
          ),
          _buildSettingsItem(
            icon: Icons.apps,
            title: 'Connected apps',
            subtitle: 'Apps connected to your account',
            onTap: () => _navigateToSubScreen(context, 'Connected Apps'),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Video and audio preferences (from 11.jpg)
          _buildSectionHeader('Video and audio preferences'),
          _buildSettingsItem(
            icon: Icons.video_settings,
            title: 'Video quality preferences',
            subtitle: 'Adjust video quality settings',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => VideoQualityScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.play_circle_filled,
            title: 'Playback',
            subtitle: 'Playback settings and controls',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PlaybacksScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.closed_caption,
            title: 'Captions',
            subtitle: 'Subtitle and caption settings',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CaptionsScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.data_saver_off,
            title: 'Data saving',
            subtitle: 'Optimize data usage',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DataSavingScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.download,
            title: 'Downloads',
            subtitle: 'Download settings and management',
            onTap: () => _navigateToSubScreen(context, 'Download Settings'),
          ),
          _buildSettingsItem(
            icon: Icons.chat,
            title: 'Live chat',
            subtitle: 'Live stream chat settings',
            onTap: () =>  Navigator.push(context, MaterialPageRoute(builder: (context) => ChatSettingsScreen(),)),
          ),
          _buildSettingsItem(
            icon: Icons.accessible,
            title: 'Accessibility',
            subtitle: 'Accessibility features',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AccessibilityScreen(),)),
          ),
          // _buildSettingsItem(
          //   icon: Icons.tv,
          //   title: 'Watch on TV',
          //   subtitle: 'TV and casting settings',
          //   onTap: () => _navigateToSubScreen(context, 'Watch on TV'),
          // ),

          const Divider(color: Colors.grey, height: 1),

          // Help and policy (from 11.jpg)
          _buildSectionHeader('Help and policy'),
          _buildSettingsItem(
            icon: Icons.help_outline,
            title: 'Help',
            subtitle: 'Get help with NebulaStream',
            onTap: () => _navigateToSubScreen(context, 'Help'),
          ),
          _buildSettingsItem(
            icon: Icons.description,
            title: 'NebulaStream Terms of Service',
            subtitle: 'Read terms and conditions',
            onTap: () => _navigateToSubScreen(context, 'Terms of Service'),
          ),
          _buildSettingsItem(
            icon: Icons.feedback,
            title: 'Send feedback',
            subtitle: 'Share your feedback with us',
            onTap: () => _navigateToSubScreen(context, 'Send Feedback'),
          ),
          _buildSettingsItem(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'About NebulaStream app',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AboutScreen(),)),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Experimental features (from 22.jpg)
          // _buildSectionHeader('Experimental'),
          // _buildSettingsItem(
          //   icon: Icons.science,
          //   title: 'Try experimental new features',
          //   subtitle: 'Test upcoming features before release',
          //   onTap: () => _navigateToSubScreen(context, 'Experimental Features'),
          // ),

          // const Divider(color: Colors.grey, height: 1),

          // NebulaStream Preferences Section (from original code)
          // _buildSectionHeader('NebulaStream Preferences'),
          // _buildSettingsItem(
          //   icon: Icons.play_arrow,
          //   title: 'Playback & performance',
          //   subtitle: 'Video quality, autoplay, and more',
          //   onTap: () => _navigateToSubScreen(context, 'Playback & Performance'),
          // ),
          // _buildSettingsItem(
          //   icon: Icons.visibility,
          //   title: 'Watch history & privacy',
          //   subtitle: 'Manage watched videos and search history',
          //   onTap: () => _navigateToSubScreen(context, 'History & Privacy'),
          // ),
          // _buildSettingsItem(
          //   icon: Icons.download,
          //   title: 'Downloads',
          //   subtitle: 'Video quality, download over Wi-Fi only',
          //   onTap: () => _navigateToSubScreen(context, 'Download Preferences'),
          // ),

          // const Divider(color: Colors.grey, height: 1),

          // Additional Help Section (from original code)
          // _buildSectionHeader('Additional Help'),
          // _buildSettingsItem(
          //   icon: Icons.help_outline,
          //   title: 'Help & feedback',
          //   subtitle: 'Get help and send feedback',
          //   onTap: () => _navigateToSubScreen(context, 'Help & Feedback'),
          // ),
          // _buildSettingsItem(
          //   icon: Icons.info_outline,
          //   title: 'About NebulaStream',
          //   subtitle: 'Version 18.45.43',
          //   onTap: () => _navigateToSubScreen(context, 'About NebulaStream App'),
          // ),

          const SizedBox(height: 20),
          _buildSignOutButton(),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      )
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 24),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Widget _buildSignOutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () {
            _showSignOutDialog(context);
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.red,
            side: const BorderSide(color: Colors.red),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: const Text(
            'SIGN OUT',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToSubScreen(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SubSettingsScreen(title: title),
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Sign out?',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'You can always sign back in to access your personalized settings, history, and more.',
            style: TextStyle(color: Colors.grey),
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
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Signed out successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text(
                'SIGN OUT',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}

class SubSettingsScreen extends StatelessWidget {
  final String title;

  const SubSettingsScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          title,
          style: const TextStyle(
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
        children: _buildSubSettingsContent(title),
      ),
    );
  }

  List<Widget> _buildSubSettingsContent(String title) {
    switch (title) {
      case 'Family Center':
        return [
          _buildSubSectionHeader('Family Management'),
          _buildSubSettingsItem('Add family member', Icons.person_add, () {}),
          _buildSubSettingsItem('Parental controls', Icons.child_care, () {}),
          _buildSubSettingsItem('Content restrictions', Icons.block, () {}),
          _buildSubSettingsItem('Screen time limits', Icons.timer, () {}),
        ];

      case 'Video Quality Preferences':
        return [
          _buildSubSectionHeader('Quality Settings'),
          _buildSubSettingsItem('Auto (recommended)', Icons.auto_awesome, () {}),
          _buildSubSettingsItem('High quality', Icons.hd, () {}),
          _buildSubSettingsItem('Data saver', Icons.data_saver_off, () {}),
          _buildSubSettingsItem('Advanced settings', Icons.tune, () {}),
        ];

      case 'Playback Settings':
        return [
          _buildSubSectionHeader('Playback Controls'),
          _buildSubSettingsItem('Autoplay', Icons.play_circle, () {}),
          _buildSubSettingsItem('Always show controls', Icons.touch_app, () {}),
          _buildSubSettingsItem('Ambient mode', Icons.visibility, () {}),
          _buildSubSettingsItem('Annotations', Icons.edit_note, () {}),
        ];

      case 'Caption Settings':
        return [
          _buildSubSectionHeader('Subtitles & Captions'),
          _buildSubSettingsItem('Caption appearance', Icons.format_color_text, () {}),
          _buildSubSettingsItem('Caption language', Icons.translate, () {}),
          _buildSubSettingsItem('Always show captions', Icons.closed_caption, () {}),
          _buildSubSettingsItem('Caption size', Icons.text_increase, () {}),
        ];

      case 'Data Saving':
        return [
          _buildSubSectionHeader('Data Usage'),
          _buildSubSettingsItem('Limit mobile data usage', Icons.smartphone, () {}),
          _buildSubSettingsItem('Wi-Fi only downloads', Icons.wifi, () {}),
          _buildSubSettingsItem('Data saver mode', Icons.data_saver_off, () {}),
          _buildSubSettingsItem('Video preview on Wi-Fi only', Icons.play_arrow, () {}),
        ];

      case 'Privacy Settings':
        return [
          _buildSubSectionHeader('Privacy Controls'),
          _buildSubSettingsItem('Activity controls', Icons.track_changes, () {}),
          _buildSubSettingsItem('Ad personalization', Icons.ads_click, () {}),
          _buildSubSettingsItem('Search history', Icons.search, () {}),
          _buildSubSettingsItem('Watch history', Icons.history, () {}),
        ];

      case 'Connected Apps':
        return [
          _buildSubSectionHeader('Connected Applications'),
          _buildSubSettingsItem('Google apps', Icons.apps, () {}),
          _buildSubSettingsItem('Third-party apps', Icons.extension, () {}),
          _buildSubSettingsItem('Services', Icons.api, () {}),
          _buildSubSettingsItem('Manage app permissions', Icons.admin_panel_settings, () {}),
        ];

      case 'Experimental Features':
        return [
          _buildSubSectionHeader('Beta Features'),
          _buildSubSettingsItem('New player design', Icons.videocam, () {}),
          _buildSubSettingsItem('Enhanced comments', Icons.comment, () {}),
          _buildSubSettingsItem('Advanced analytics', Icons.analytics, () {}),
          _buildSubSettingsItem('Dark mode improvements', Icons.dark_mode, () {}),
        ];

      case 'About':
        return [
          _buildSubSectionHeader('NebulaStream Information'),
          _buildSubSettingsItem('App version', Icons.info, () {}),
          _buildSubSettingsItem('Terms of service', Icons.description, () {}),
          _buildSubSettingsItem('Privacy policy', Icons.privacy_tip, () {}),
          _buildSubSettingsItem('Open source licenses', Icons.code, () {}),
        ];

      default:
        return [
          _buildSubSectionHeader('Settings'),
          _buildSubSettingsItem('Option 1', Icons.settings, () {}),
          _buildSubSettingsItem('Option 2', Icons.tune, () {}),
          _buildSubSettingsItem('Option 3', Icons.more_horiz, () {}),
          _buildSubSectionHeader('More options'),
          _buildSubSettingsItem('Advanced settings', Icons.build, () {}),
          _buildSubSettingsItem('Reset to default', Icons.restore, () {}),
        ];
    }
  }

  Widget _buildSubSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      )
    );
  }

  Widget _buildSubSettingsItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 24),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey,
        size: 16,
      ),
      onTap: onTap,
    );
  }
}