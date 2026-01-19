import 'package:flutter/material.dart';
import 'package:nebule_stream/Screens/BottomWidgets/Upload_Widgets/UploadScreen.dart';
import 'package:nebule_stream/Screens/BottomWidgets/Home_Widgets/Homescreen.dart';
import 'package:nebule_stream/Screens/BottomWidgets/ProfileWidgets/ProfileScreen.dart';
import 'package:nebule_stream/Screens/BottomWidgets/Shorts_Widgets/ShortScreen.dart';

import 'BottomWidgets/Subscrip_Widgets/subscription_screen.dart';

class BottomScreen extends StatefulWidget {
  const BottomScreen({super.key});

  @override
  _BottomScreenState createState() => _BottomScreenState();
}

class _BottomScreenState extends State<BottomScreen> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  final List<Widget> _pages = [
    HomeScreen(),
    Shortscreen(),
    UploadScreen(),
    SubscriptionScreen(),
    ProfileScreen(),
  ];

  void _toggleSearch() {
    setState(() {
      if (_isSearching) {
        _searchController.clear();
        _isSearching = false;
      } else {
        _isSearching = true;
      }
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: _isSearching 
            ? Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _searchController,
                  autofocus: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search videos and shorts...',
                    hintStyle: const TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                      onPressed: _clearSearch,
                    ),
                  ),
                  onChanged: (value) {
                    // Search functionality will be handled in individual screens
                  },
                ),
              )
            : Row(
                children: [
                  Container(
                    height: 32,
                    width: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade600, Colors.blue.shade800],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.play_arrow_rounded, 
                        size: 28, 
                        color: Colors.white
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Nebula",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Stream",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w300,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
        actions: _isSearching 
            ? [
                // Close button when searching
                IconButton(
                  onPressed: _toggleSearch,
                  icon: const Icon(Icons.close, color: Colors.white, size: 24),
                  tooltip: 'Close',
                ),
              ]
            : [
                // Cast icon
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.cast, color: Colors.white, size: 24),
                  tooltip: 'Cast',
                ),
                // Notification icon with badge
                Stack(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none, color: Colors.white, size: 24),
                      tooltip: 'Notifications',
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 12,
                          minHeight: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                // Search icon
                IconButton(
                  onPressed: _toggleSearch,
                  icon: const Icon(Icons.search, color: Colors.white, size: 24),
                  tooltip: 'Search',
                ),
                // User profile with circular avatar
                
              ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.black,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(
            color: Colors.grey,
          ),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, color: _currentIndex == 0 ? Colors.white : Colors.grey),
              activeIcon: const Icon(Icons.home, color: Colors.white),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.play_circle_outline, color: _currentIndex == 1 ? Colors.white : Colors.grey),
              activeIcon: const Icon(Icons.play_circle, color: Colors.white),
              label: 'Short',
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.subscriptions_outlined, color: _currentIndex == 3 ? Colors.white : Colors.grey),
              activeIcon: const Icon(Icons.subscriptions, color: Colors.white),
              label: 'Subscriptions',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, color: _currentIndex == 4 ? Colors.white : Colors.grey),
              activeIcon: const Icon(Icons.person, color: Colors.white),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

}

// Enhanced Page Widgets

final List<String> channels = [
  'Tech Channel',
  'Music Hub',
  'Sports Central',
  'Cooking Master',
  'Travel Vlogs',
  'Gaming Zone',
];

@override
Widget build(BuildContext context) {
  return ListView(
    children: [
      Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'Your Subscriptions',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      ...channels.map((channel) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue,
            child: Text(channel[0], style: const TextStyle(color: Colors.white)),
          ),
          title: Text(channel),
          subtitle: const Text('New video available'),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'LIVE',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        );
      }).toList(),
    ],
  );
}