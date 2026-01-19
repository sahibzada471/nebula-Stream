
import 'package:flutter/material.dart';
import 'package:nebule_stream/Screens/BottomWidgets/ProfileWidgets/ListWidgets/playlists_screen.dart' show PlaylistsContent;
import 'package:url_launcher/url_launcher.dart';

import 'ListWidgets/downloads_screen.dart';
import 'ListWidgets/history_screen.dart' show HistoryContent;
import 'ListWidgets/setting_widgets/settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MainProfileContent(),
    const HistoryContent(),
    const PlaylistsContent(),
    const DownloadsContent(),
  ];

  // Add this to handle back button
  Future<bool> _onWillPop() async {
    if (_currentIndex != 0) {
      // If not on main profile screen, go back to main profile
      setState(() {
        _currentIndex = 0;
      });
      return false; // Don't exit app
    }
    return true; // Exit app only when on main profile screen
  }

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen = MediaQuery.of(context).size.width > 600;
    
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Row(
          children: [
            if (isLargeScreen) _buildSideNavigation(),
            Expanded(
              child: _screens[_currentIndex],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSideNavigation() {
    return Container(
      width: 80,
      color: Colors.black,
      child: Column(
        children: [
          const SizedBox(height: 20),
          _buildSideNavItem(Icons.person, 'Profile', 0),
          _buildSideNavItem(Icons.history, 'History', 1),
          _buildSideNavItem(Icons.playlist_play, 'Playlists', 2),
          _buildSideNavItem(Icons.download, 'Downloads', 3),
        ],
      ),
    );
  }

  Widget _buildSideNavItem(IconData icon, String label, int index) {
    final bool isSelected = _currentIndex == index;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(
              icon,
              color: isSelected ? Colors.red : Colors.grey,
              size: 24,
            ),
            onPressed: () {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.red : Colors.grey,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class MainProfileContent extends StatelessWidget {
  const MainProfileContent({super.key});

  // Function to show account selection dialog
  void _showAccountSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Choose an account',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: [
                _buildAccountItem(
                  context,
                  'John Doe',
                  'john.doe@gmail.com',
                  'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
                ),
                _buildAccountItem(
                  context,
                  'Jane Smith',
                  'jane.smith@gmail.com',
                  'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
                ),
                _buildAccountItem(
                  context,
                  'Work Account',
                  'work.company@gmail.com',
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
                ),
                const Divider(color: Colors.grey),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                  title: const Text(
                    'Add another account',
                    style: TextStyle(color: Colors.blue),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    _launchGmailApp();
                  },
                ),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: Icon(Icons.manage_accounts, color: Colors.grey),
                  ),
                  title: const Text(
                    'Manage accounts on this device',
                    style: TextStyle(color: Colors.grey),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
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
          ],
        );
      },
    );
  }

  Widget _buildAccountItem(BuildContext context, String name, String email, String imageUrl) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imageUrl),
        radius: 20,
      ),
      title: Text(
        name,
        style: const TextStyle(color: Colors.white),
      ),
      subtitle: Text(
        email,
        style: const TextStyle(color: Colors.grey),
      ),
      trailing: const Icon(Icons.check, color: Colors.blue, size: 20),
      onTap: () {
        Navigator.of(context).pop();
        _showChannelCreationDialog(context, email);
      },
    );
  }

  void _showChannelCreationDialog(BuildContext context, String email) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Create a channel',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'When you create a channel, we\'ll also create a Brand Account that\'s connected to your personal Google Account. Learn more',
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
                _showChannelSetupDialog(context);
              },
              child: const Text(
                'CREATE',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showChannelSetupDialog(BuildContext context) {
    TextEditingController channelNameController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Set up your channel',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey[800],
                child: const Icon(Icons.person, size: 40, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: channelNameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Channel name',
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                ),
              ),
            ],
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
                  SnackBar(
                    content: Text('Channel "${channelNameController.text}" created successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text(
                'CREATE CHANNEL',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        );
      },
    );
  }

  // Function to launch Gmail app
  Future<void> _launchGmailApp() async {
    const url = 'googlegmail://';
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        // If Gmail app is not installed, open Gmail in browser
        const webUrl = 'https://gmail.com';
        if (await canLaunchUrl(Uri.parse(webUrl))) {
          await launchUrl(Uri.parse(webUrl));
        }
      }
    } catch (e) {
      print('Error launching Gmail: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen = MediaQuery.of(context).size.width > 600;
    
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height,
        ),
        child: Column(
          children: [
            _buildProfileHeader(isLargeScreen, context),
            _buildStatsRow(isLargeScreen),
            _buildActionButtons(isLargeScreen, context),
            _buildMenuItems(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(bool isLargeScreen, BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(isLargeScreen ? 24.0 : 16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: isLargeScreen ? 50 : 40,
            backgroundColor: Colors.grey[800],
            backgroundImage: const NetworkImage(
              'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
            ),
          ),
          SizedBox(width: isLargeScreen ? 24 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Name',
                  style: TextStyle(
                    fontSize: isLargeScreen ? 24 : 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '@yourusername',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: isLargeScreen ? 16 : 14,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: isLargeScreen ? 200 : double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: const BorderSide(color: Colors.blue),
                    ),
                    child: const Text(
                      'Manage your channel',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(bool isLargeScreen) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: isLargeScreen ? 20 : 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[800]!),
        ),
      ),
     
    );
  }

  
  Widget _buildActionButtons(bool isLargeScreen, BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(isLargeScreen ? 24.0 : 16.0),
      child: isLargeScreen 
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionButton('Your videos', Icons.play_arrow, isLargeScreen, () {}),
                const SizedBox(width: 16),
                _buildActionButton('Create channel', Icons.edit, isLargeScreen, 
                  () => _showAccountSelectionDialog(context)),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: _buildActionButton('Your videos', Icons.play_arrow, isLargeScreen, () {}),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton('Create channel', Icons.edit, isLargeScreen,
                    () => _showAccountSelectionDialog(context)),
                ),
              ],
            ),
    );
  }

  Widget _buildActionButton(String text, IconData icon, bool isLargeScreen, VoidCallback onPressed) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: isLargeScreen ? 24 : 20, color: Colors.blue),
      label: Text(
        text,
        style: TextStyle(
          color: Colors.blue,
          fontSize: isLargeScreen ? 16 : 14,
        ),
      ),
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: isLargeScreen ? 16 : 12),
        side: const BorderSide(color: Colors.blue),
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    final menuItems = [
      _MenuItem(Icons.history, 'History', 1, false),
      _MenuItem(Icons.playlist_play, 'Playlists', 2, false),
      _MenuItem(Icons.download, 'Downloads', 3, false),
      _MenuItem(Icons.movie, 'Your movies', 0, true),
      _MenuItem(Icons.video_library, 'Your videos', 0, true),
      _MenuItem(Icons.watch_later, 'Watch later', 0, true),
      _MenuItem(Icons.thumb_up, 'Liked videos', 0, true),
      _MenuItem(Icons.settings, 'Settings', 4, true),
      _MenuItem(Icons.help_outline, 'Help & feedback', 0, true),
    ];

    return Column(
      children: menuItems
          .map((item) => _buildMenuItem(
                icon: item.icon,
                title: item.title,
                index: item.index,
                isNavigation: item.isNavigation,
                context: context,
              ))
          .toList(),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required int index,
    required bool isNavigation,
    required BuildContext context,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.grey[400],
        size: 24,
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey[500],
        size: 16,
      ),
      onTap: () {
        if (isNavigation) {
          // Navigate to different screens using Navigator
          if (title == 'Settings') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          } else {
            // For other navigation items, show coming soon
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$title - Coming Soon!'),
                backgroundColor: Colors.blue,
              ),
            );
          }
        } else {
          // Use internal navigation for History, Playlists, Downloads
          final profileState = context.findAncestorStateOfType<_ProfileScreenState>();
          if (profileState != null) {
            // ignore: invalid_use_of_protected_member
            profileState.setState(() {
              profileState._currentIndex = index;
            });
          }
        }
      },
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final int index;
  final bool isNavigation;

  _MenuItem(this.icon, this.title, this.index, this.isNavigation);
}