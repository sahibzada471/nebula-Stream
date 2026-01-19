import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Mobile Notifications Section
  bool scheduledDigest = false;
  bool subscriptions = true;
  bool recommendedVideos = true;
  bool recommendedWaysToCreate = false;
  bool activityOnMyChannel = true;
  bool postSuggestions = true;
  bool activityOnMyComments = true;
  
  // Other Notifications Section
  bool mentions = true;
  bool othersReusingMyContent = true;
  bool productUpdates = false;
  bool promotionalContent = false;
  bool watchOnTV = true;
  bool disableSoundsVibrations = false;
  bool newBadges = true;

  // Custom time for disabling notifications
  TimeOfDay? disableStartTime;
  TimeOfDay? disableEndTime;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 380;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.04,
              vertical: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mobile Notifications Section
                _buildSectionHeader(
                  title: 'Mobile notifications',
                  screenWidth: screenWidth,
                ),
                SizedBox(height: screenHeight * 0.02),

                // Scheduled Digest
                _buildNotificationTileWithCustom(
                  title: 'Scheduled digest',
                  description: 'Get all your notifications as a daily digest at 7:00 pm. Tap to customise delivery time',
                  value: scheduledDigest,
                  onChanged: (value) {
                    setState(() {
                      scheduledDigest = value!;
                    });
                  },
                  showCustomizeButton: true,
                  onCustomizePressed: () {
                    // Show time picker dialog
                    _showTimePickerDialog();
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Subscriptions
                _buildNotificationTile(
                  title: 'Subscriptions',
                  description: 'Notify me about activity from the channels I\'m subscribed to',
                  value: subscriptions,
                  onChanged: (value) {
                    setState(() {
                      subscriptions = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Channel Settings Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(screenWidth * 0.04),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF333333)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Channel settings',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 16 : 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Text(
                        'Tap here to manage notification settings for each subscribed channel',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 13 : 14,
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.015),
                      ElevatedButton(
                        onPressed: () {
                          // Navigate to channel settings
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF333333),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: Colors.white.withOpacity(0.1)),
                          ),
                          minimumSize: Size(double.infinity, 48),
                        ),
                        child: Text(
                          'Manage channel notifications',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 14 : 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                // Recommended Videos
                _buildNotificationTile(
                  title: 'Recommended videos',
                  description: 'Notify me of videos I might like based on what I watch',
                  value: recommendedVideos,
                  onChanged: (value) {
                    setState(() {
                      recommendedVideos = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Recommended ways to create
                _buildNotificationTile(
                  title: 'Recommended ways to create',
                  description: 'Notify me with recommended trends and ways to create',
                  value: recommendedWaysToCreate,
                  onChanged: (value) {
                    setState(() {
                      recommendedWaysToCreate = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Activity on my channel
                _buildNotificationTile(
                  title: 'Activity on my channel',
                  description: 'Notify me about comments and other activity on my channel or videos',
                  value: activityOnMyChannel,
                  onChanged: (value) {
                    setState(() {
                      activityOnMyChannel = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Post suggestions
                _buildNotificationTile(
                  title: 'Post suggestions',
                  description: 'Notify me of suggested posts for my channel',
                  value: postSuggestions,
                  onChanged: (value) {
                    setState(() {
                      postSuggestions = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Activity on my comments
                _buildNotificationTile(
                  title: 'Activity on my comments',
                  description: 'Notify me about replies, likes, and other activity on my comments, and activity on my posts on other channels',
                  value: activityOnMyComments,
                  onChanged: (value) {
                    setState(() {
                      activityOnMyComments = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.03),

                // Separator
                Container(
                  height: 1,
                  color: const Color(0xFF333333),
                ),

                SizedBox(height: screenHeight * 0.03),

                // Other Notifications Section
                _buildSectionHeader(
                  title: 'Other notifications',
                  screenWidth: screenWidth,
                ),
                SizedBox(height: screenHeight * 0.02),

                // Mentions
                _buildNotificationTile(
                  title: 'Mentions',
                  description: 'Notify me when others mention my channel',
                  value: mentions,
                  onChanged: (value) {
                    setState(() {
                      mentions = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Others reusing my content
                _buildNotificationTile(
                  title: 'Others reusing my content',
                  description: 'Notify me when others share, remix, or respond to my content on their channels',
                  value: othersReusingMyContent,
                  onChanged: (value) {
                    setState(() {
                      othersReusingMyContent = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Product updates
                _buildNotificationTile(
                  title: 'Product updates',
                  description: 'Notify me of new product updates and announcements',
                  value: productUpdates,
                  onChanged: (value) {
                    setState(() {
                      productUpdates = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Promotional content and offerings
                _buildNotificationTile(
                  title: 'Promotional content and offerings',
                  description: 'Notify me of promotional content and offerings, like members-only perks',
                  value: promotionalContent,
                  onChanged: (value) {
                    setState(() {
                      promotionalContent = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Watch on TV
                _buildNotificationTile(
                  title: 'Watch on TV',
                  description: 'Suggest videos I might like to watch on TV',
                  value: watchOnTV,
                  onChanged: (value) {
                    setState(() {
                      watchOnTV = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Disable sounds & vibrations
                _buildNotificationTileWithCustom(
                  title: 'Disable sounds & vibrations',
                  description: disableSoundsVibrations 
                      ? 'Silence notifications during ${disableStartTime != null ? '${disableStartTime!.format(context)} - ${disableEndTime!.format(context)}' : 'custom hours'}'
                      : 'Silence notifications during the hours you specify. Tap to customize time',
                  value: disableSoundsVibrations,
                  onChanged: (value) {
                    setState(() {
                      disableSoundsVibrations = value!;
                      if (!disableSoundsVibrations) {
                        disableStartTime = null;
                        disableEndTime = null;
                      }
                    });
                  },
                  showCustomizeButton: true,
                  onCustomizePressed: () {
                    // Show time range picker
                    _showTimeRangePickerDialog();
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.02),

                // New badges
                _buildNotificationTile(
                  title: 'New badges',
                  description: 'Notify me when I receive a new badge',
                  value: newBadges,
                  onChanged: (value) {
                    setState(() {
                      newBadges = value!;
                    });
                  },
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required double screenWidth,
  }) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  Widget _buildNotificationTile({
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool?> onChanged,
    required double screenWidth,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF1A73E8),
            activeTrackColor: const Color(0xFF1A73E8).withOpacity(0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTileWithCustom({
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool?> onChanged,
    required bool showCustomizeButton,
    required VoidCallback onCustomizePressed,
    required double screenWidth,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: const Color(0xFF1A73E8),
                activeTrackColor: const Color(0xFF1A73E8).withOpacity(0.5),
              ),
            ],
          ),
          
          if (showCustomizeButton && value) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onCustomizePressed,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                child: Text(
                  'Customize',
                  style: TextStyle(
                    fontSize: 14,
                    color: const Color(0xFF1A73E8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _showTimePickerDialog() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: 19, minute: 0), // 7:00 PM
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF1A73E8),
              onPrimary: Colors.white,
              surface: Color(0xFF1A1A1A),
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: const Color(0xFF1A1A1A),
          ),
          child: child!,
        );
      },
    );
    
    if (pickedTime != null) {
      // Handle the selected time
      // You could update the description text with the new time
    }
  }

  Future<void> _showTimeRangePickerDialog() async {
    final TimeOfDay? startTime = await showTimePicker(
      context: context,
      initialTime: disableStartTime ?? TimeOfDay(hour: 22, minute: 0), // 10:00 PM
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF1A73E8),
              onPrimary: Colors.white,
              surface: Color(0xFF1A1A1A),
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: const Color(0xFF1A1A1A),
          ),
          child: child!,
        );
      },
    );

    if (startTime != null) {
      final TimeOfDay? endTime = await showTimePicker(
        context: context,
        initialTime: disableEndTime ?? TimeOfDay(hour: 7, minute: 0), // 7:00 AM
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFF1A73E8),
                onPrimary: Colors.white,
                surface: Color(0xFF1A1A1A),
                onSurface: Colors.white,
              ),
              dialogBackgroundColor: const Color(0xFF1A1A1A),
            ),
            child: child!,
          );
        },
      );

      if (endTime != null) {
        setState(() {
          disableStartTime = startTime;
          disableEndTime = endTime;
        });
      }
    }
  }
}