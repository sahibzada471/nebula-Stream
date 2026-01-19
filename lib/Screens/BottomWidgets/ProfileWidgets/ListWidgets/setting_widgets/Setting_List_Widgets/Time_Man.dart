import 'package:flutter/material.dart';

class TimeManagementScreen extends StatefulWidget {
  const TimeManagementScreen({super.key});

  @override
  State<TimeManagementScreen> createState() => _TimeManagementScreenState();
}

class _TimeManagementScreenState extends State<TimeManagementScreen> {
  final List<Map<String, dynamic>> weeklyData = [
    {'day': 'Fri', 'time': 90, 'label': '90'},
    {'day': 'Sat', 'time': 60, 'label': '60'},
    {'day': 'Sun', 'time': 30, 'label': '30'},
    {'day': 'Mon', 'time': 45, 'label': '45'},
    {'day': 'Tue', 'time': 75, 'label': '75'},
    {'day': 'Wed', 'time': 90, 'label': '90'},
    {'day': 'Today', 'time': 0, 'label': '0'},
  ];

  bool bedtimeReminder = false;
  bool breakReminder = false;
  bool dailyLimitEnabled = false;
  int dailyLimitMinutes = 60;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 380;
    final chartHeight = screenHeight * 0.2;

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
          'Time watched',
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
                // Header Stats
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
                      const Text(
                        'Time management',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '41 min',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.005),
                                const Text(
                                  'daily average',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B5E20),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  color: Color(0xFF4CAF50),
                                  size: 14,
                                ),
                                SizedBox(width: screenWidth * 0.015),
                                Text(
                                  '46%',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 12 : 13,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF4CAF50),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                // Bar Chart Section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(screenWidth * 0.04),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF333333)),
                  ),
                  child: Column(
                    children: [
                      // Chart Container with fixed height
                      SizedBox(
                        height: chartHeight + 30, // Added extra height for labels
                        child: _buildChart(screenWidth, chartHeight),
                      ),
                      
                      // X-axis labels
                      SizedBox(height: screenHeight * 0.01),
                      _buildXAxisLabels(screenWidth, isSmallScreen),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                // Today & Last 7 Days Stats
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Today',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 13 : 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.005),
                                const Text(
                                  '0 min',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Last 7 days',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 13 : 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.005),
                                const Text(
                                  '4 hr 45 min',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: screenHeight * 0.02),
                      Text(
                        'Stats are based on your watch history across NebulaStream products '
                        '(except NebulaStream Music and NebulaStream TV).',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 11 : 12,
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      ),
                      
                      SizedBox(height: screenHeight * 0.01),
                      GestureDetector(
                        onTap: () {
                          // Handle Learn More
                        },
                        child: Text(
                          'Learn more',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 11 : 12,
                            color: const Color(0xFF1A73E8),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                // Reminders Section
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
                        'Reminders',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      
                      _buildReminderTile(
                        title: 'Remind me when it\'s bedtime',
                        subtitle: 'Off',
                        value: bedtimeReminder,
                        onChanged: (value) {
                          setState(() {
                            bedtimeReminder = value!;
                          });
                        },
                        screenWidth: screenWidth,
                      ),
                      
                      SizedBox(height: screenHeight * 0.015),
                      
                      _buildReminderTile(
                        title: 'Remind me to take a break',
                        subtitle: 'Off',
                        value: breakReminder,
                        onChanged: (value) {
                          setState(() {
                            breakReminder = value!;
                          });
                        },
                        screenWidth: screenWidth,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                // Daily Limits Section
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
                        'Daily limits',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Set daily limit',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 14 : 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.005),
                                Text(
                                  'Currently not set',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 12 : 14,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: dailyLimitEnabled,
                            onChanged: (value) {
                              setState(() {
                                dailyLimitEnabled = value;
                              });
                            },
                            activeColor: const Color(0xFF1A73E8),
                          ),
                        ],
                      ),
                      
                      if (dailyLimitEnabled) ...[
                        SizedBox(height: screenHeight * 0.03),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    'Daily limit: $dailyLimitMinutes min',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 14 : 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1B5E20),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${(dailyLimitMinutes / 60).toStringAsFixed(1)} hr',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12 : 13,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF4CAF50),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: screenHeight * 0.02),
                            Slider(
                              value: dailyLimitMinutes.toDouble(),
                              min: 15,
                              max: 240,
                              divisions: 15,
                              label: '$dailyLimitMinutes min',
                              onChanged: (value) {
                                setState(() {
                                  dailyLimitMinutes = value.round();
                                });
                              },
                              activeColor: const Color(0xFF1A73E8),
                              inactiveColor: const Color(0xFF333333),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '15 min',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 10 : 11,
                                    color: Colors.white70,
                                  ),
                                ),
                                Text(
                                  '4 hr',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 10 : 11,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChart(double screenWidth, double chartHeight) {
    final maxTime = weeklyData
        .map((e) => e['time'] as int)
        .reduce((a, b) => a > b ? a : b)
        .toDouble();
    
    // Calculate available width for the chart (excluding Y-axis labels)
    final availableWidth = screenWidth * 0.75;
    final barCount = weeklyData.length;
    final barSpacing = availableWidth * 0.03;
    final totalBarSpacing = barSpacing * (barCount - 1);
    final barWidth = (availableWidth - totalBarSpacing) / barCount;

    return SizedBox(
      height: chartHeight + 30, // Extra space for value labels
      child: Stack(
        children: [
          // Grid lines
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(top: 30, bottom: 0), // Space for value labels
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildGridLine(),
                  _buildGridLine(),
                  _buildGridLine(),
                  _buildGridLine(),
                ],
              ),
            ),
          ),
          
          // Y-axis labels
          Positioned(
            left: 0,
            top: 30, // Start after value labels
            bottom: 0,
            child: SizedBox(
              width: screenWidth * 0.1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildYAxisLabel('90 min'),
                  _buildYAxisLabel('60 min'),
                  _buildYAxisLabel('30 min'),
                  _buildYAxisLabel('0 min'),
                ],
              ),
            ),
          ),
          
          // Bars with value labels
          Positioned(
            left: screenWidth * 0.12,
            right: 0,
            top: 0, // Start from top to include value labels
            bottom: 0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: weeklyData.asMap().entries.map((entry) {
                final index = entry.key;
                final data = entry.value;
                final isToday = data['day'] == 'Today';
                final barHeight = (data['time'] / maxTime) * (chartHeight - 30);
                
                return SizedBox(
                  width: barWidth,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Value label - positioned above the bar
                      if (data['time'] > 0) ...[
                        Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                          decoration: BoxDecoration(
                            color: isToday ? const Color(0xFF1A73E8) : const Color(0xFF4285F4),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Text(
                            '${data['label']}',
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              height: 1,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: 2),
                      ],
                      
                      // Bar
                      Container(
                        width: barWidth * 0.7,
                        height: barHeight > 0 ? barHeight : 0,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: isToday
                                ? [
                                    const Color(0xFF1A73E8),
                                    const Color(0xFF1A73E8).withOpacity(0.7),
                                  ]
                                : [
                                    const Color(0xFF4285F4),
                                    const Color(0xFF4285F4).withOpacity(0.7),
                                  ],
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(3),
                            topRight: Radius.circular(3),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildXAxisLabels(double screenWidth, bool isSmallScreen) {
    final availableWidth = screenWidth * 0.75;
    final barCount = weeklyData.length;
    final barSpacing = availableWidth * 0.03;
    final totalBarSpacing = barSpacing * (barCount - 1);
    final barWidth = (availableWidth - totalBarSpacing) / barCount;
    
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.only(left: screenWidth * 0.12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: weeklyData.map((data) {
            final bool isToday = data['day'] == 'Today';
            return SizedBox(
              width: barWidth,
              child: Center(
                child: Text(
                  data['day'],
                  style: TextStyle(
                    fontSize: isSmallScreen ? 11 : 12,
                    fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                    color: isToday ? Colors.white : Colors.white70,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildYAxisLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 11,
        color: Colors.white70,
        fontWeight: FontWeight.w500,
      ),
      textAlign: TextAlign.right,
    );
  }

  Widget _buildGridLine() {
    return Container(
      height: 1,
      color: const Color(0xFF333333),
    );
  }

  Widget _buildReminderTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool?> onChanged,
    required double screenWidth,
  }) {
    return Container(
      padding: EdgeInsets.all(screenWidth * 0.03),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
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
}