// import 'package:flutter/material.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final List<Map<String, dynamic>> categories = [
//     {'name': 'All', 'icon': Icons.explore},
//     {'name': 'Music', 'icon': Icons.music_note},
//     {'name': 'Gaming', 'icon': Icons.sports_esports},
//     {'name': 'Live', 'icon': Icons.live_tv},
//     {'name': 'Mixes', 'icon': Icons.mic_external_on_outlined},
//     {'name': 'Flutter', 'icon': Icons.flutter_dash},
//     {'name': 'Comedy', 'icon': Icons.emoji_emotions},
//     {'name': 'Coding', 'icon': Icons.code},
//     {'name': 'Cooking', 'icon': Icons.restaurant},
//     {'name': 'Travel', 'icon': Icons.travel_explore},
//     {'name': 'Sports', 'icon': Icons.sports_basketball},
//     {'name': 'News', 'icon': Icons.newspaper},
//     {'name': 'Learning', 'icon': Icons.school},
//   ];
  
//   String activeCategory = 'All';
//   final ScrollController _scrollController = ScrollController();

//   // Mock video data
//   final List<Map<String, dynamic>> videos = [
//     {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     },
//      {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     }, {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=1',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=2',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=3',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=4',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://picsum.photos/320/180?random=5',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//     },
//   ];

//   final List<Map<String, dynamic>> shorts = [
//     {
//       'title': 'Amazing Flutter Animation',
//       'views': '125K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=6',
//     },
//     {
//       'title': 'Quick Coding Tips',
//       'views': '89K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=7',
//     },
//     {
//       'title': 'Flutter Widget Magic',
//       'views': '156K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=8',
//     },
//     {
//       'title': 'Mobile Development',
//       'views': '78K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=9',
//     },
//     {
//       'title': 'Amazing Flutter Animation',
//       'views': '125K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=6',
//     },
//     {
//       'title': 'Quick Coding Tips',
//       'views': '89K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=7',
//     },
//     {
//       'title': 'Flutter Widget Magic',
//       'views': '156K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=8',
//     },
//     {
//       'title': 'Mobile Development',
//       'views': '78K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=9',
//     },{
//       'title': 'Amazing Flutter Animation',
//       'views': '125K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=6',
//     },
//     {
//       'title': 'Quick Coding Tips',
//       'views': '89K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=7',
//     },
//     {
//       'title': 'Flutter Widget Magic',
//       'views': '156K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=8',
//     },
//     {
//       'title': 'Mobile Development',
//       'views': '78K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=9',
//     },{
//       'title': 'Amazing Flutter Animation',
//       'views': '125K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=6',
//     },
//     {
//       'title': 'Quick Coding Tips',
//       'views': '89K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=7',
//     },
//     {
//       'title': 'Flutter Widget Magic',
//       'views': '156K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=8',
//     },
//     {
//       'title': 'Mobile Development',
//       'views': '78K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=9',
//     },{
//       'title': 'Amazing Flutter Animation',
//       'views': '125K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=6',
//     },
//     {
//       'title': 'Quick Coding Tips',
//       'views': '89K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=7',
//     },
//     {
//       'title': 'Flutter Widget Magic',
//       'views': '156K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=8',
//     },
//     {
//       'title': 'Mobile Development',
//       'views': '78K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=9',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: CustomScrollView(
//         controller: _scrollController,
//         slivers: [
//           // YouTube-style Categories Tab Bar with Icons
//           SliverToBoxAdapter(
//             child: Container(
//               height: 56,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: categories.length,
//                 itemBuilder: (context, index) {
//                   final category = categories[index];
//                   final isActive = activeCategory == category['name'];
                  
//                   return Container(
//                     margin: const EdgeInsets.only(right: 8),
//                     child: ElevatedButton.icon(
//                       onPressed: () {
//                         setState(() {
//                           activeCategory = category['name'];
//                         });
//                       },
//                       icon: Icon(
//                         category['icon'],
//                         size: 16,
//                         color: isActive ? Colors.black : Colors.white,
//                       ),
//                       label: Text(
//                         category['name'],
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: isActive 
//                             ? Colors.white 
//                             : Colors.grey[800],
//                         foregroundColor: isActive 
//                             ? Colors.black 
//                             : Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 6,
//                         ),
//                         elevation: 0,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),

//           // Shorts Section Header
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 24,
//                     height: 24,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.blue.shade400, Colors.red.shade400],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.play_arrow,
//                         color: Colors.white,
//                         size: 16,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   const Text(
//                     'Shorts',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Shorts Horizontal List
//           SliverToBoxAdapter(
//             child: SizedBox(
//               height: 220,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: shorts.length,
//                 itemBuilder: (context, index) {
//                   final short = shorts[index];
//                   return Container(
//                     width: 120,
//                     margin: EdgeInsets.only(
//                       right: index == shorts.length - 1 ? 0 : 12,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Short thumbnail
//                         Expanded(
//                           child: Container(
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(8),
//                               image: DecorationImage(
//                                 image: NetworkImage(short['thumbnail']),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         // Short title
//                         Text(
//                           short['title'],
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w500,
//                             fontSize: 12,
//                           ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           short['views'],
//                           style: TextStyle(
//                             color: Colors.grey[400],
//                             fontSize: 11,
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),

//           // Recommended Videos Section Header
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
//               child: Text(
//                 'Recommended for you',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),

//           // Videos Grid
//           SliverList(
//             delegate: SliverChildBuilderDelegate(
//               (context, index) {
//                 final video = videos[index % videos.length];
//                 return Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   child: Column(
//                     children: [
//                       // Thumbnail with duration
//                     Stack(
//   children: [
//     Container(
//       width: double.infinity,
//       height: 200,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         image: DecorationImage(
//           image: NetworkImage(video['thumbnail']),
//           fit: BoxFit.cover,
//         ),
//       ),
//     ),
//     // YouTube-style play button overlay
//     Positioned.fill(
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: Colors.black.withOpacity(0.3),
//         ),
//         child: const Center(
//           child: CircleAvatar(
//             backgroundColor: Colors.black54,
//             radius: 24,
//             child: Icon(
//               Icons.play_arrow,
//               color: Colors.white,
//               size: 32,
//             ),
//           ),
//         ),
//       ),
//     ),
//     // Duration badge
//     Positioned(
//       bottom: 8,
//       right: 8,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//         decoration: BoxDecoration(
//           color: Colors.black87,
//           borderRadius: BorderRadius.circular(4),
//         ),
//         child: Text(
//           video['duration'],
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 12,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//     ),
//   ],
// ),   const SizedBox(height: 12),
//                       // Video info
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 4),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Channel avatar
//                             Container(
//                               width: 36,
//                               height: 36,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: Colors.grey[400],
//                               ),
//                               child: const Icon(Icons.person, color: Colors.white, size: 20),
//                             ),
//                             const SizedBox(width: 12),
//                             // Title and metadata
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     video['title'],
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 14,
//                                       height: 1.3,
//                                     ),
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     video['channel'],
//                                     style: TextStyle(
//                                       color: Colors.grey[400],
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   Text(
//                                     '${video['views']} • ${video['time']}',
//                                     style: TextStyle(
//                                       color: Colors.grey[400],
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             IconButton(
//                               onPressed: () {},
//                               icon: const Icon(Icons.more_vert, color: Colors.white, size: 16),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//               childCount: videos.length * 2, // For infinite scroll feel
//             ),
//           ),

//           // Bottom padding
//           const SliverToBoxAdapter(
//             child: SizedBox(height: 80),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:nebule_stream/Screens/ProfileWidgets/ListWidgets/setting_widgets/mang_history.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
// import 'package:cached_network_image/cached_network_image.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final List<Map<String, dynamic>> categories = [
//     {'name': 'All', 'icon': Icons.explore},
//     {'name': 'Music', 'icon': Icons.music_note},
//     {'name': 'Gaming', 'icon': Icons.sports_esports},
//     {'name': 'Live', 'icon': Icons.live_tv},
//     {'name': 'Mixes', 'icon': Icons.mic_external_on_outlined},
//     {'name': 'Flutter', 'icon': Icons.flutter_dash},
//     {'name': 'Comedy', 'icon': Icons.emoji_emotions},
//     {'name': 'Coding', 'icon': Icons.code},
//     {'name': 'Cooking', 'icon': Icons.restaurant},
//     {'name': 'Travel', 'icon': Icons.travel_explore},
//     {'name': 'Sports', 'icon': Icons.sports_basketball},
//     {'name': 'News', 'icon': Icons.newspaper},
//     {'name': 'Learning', 'icon': Icons.school},
//   ];
  
//   String activeCategory = 'All';
//   final ScrollController _scrollController = ScrollController();

//   // Mock video data with actual YouTube video IDs
//   final List<Map<String, dynamic>> videos = [
//     {
//       'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
//       'channel': 'Flutter Explained',
//       'views': '152K views',
//       'time': '3 days ago',
//       'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
//       'duration': '32:15',
//       'channelImage': 'https://picsum.photos/50/50?random=10',
//       'videoId': 'x0uinJvhNxI',
//     },
//     {
//       'title': 'Building a Social Media App with Flutter & Firebase',
//       'channel': 'Code With Andrea',
//       'views': '289K views',
//       'time': '1 week ago',
//       'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
//       'duration': '45:30',
//       'channelImage': 'https://picsum.photos/50/50?random=11',
//       'videoId': 'vqPG1tU6-c0',
//     },
//     {
//       'title': 'Flutter Animations Tutorial - Create Beautiful UI',
//       'channel': 'Flutter Mapp',
//       'views': '134K views',
//       'time': '2 days ago',
//       'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
//       'duration': '28:45',
//       'channelImage': 'https://picsum.photos/50/50?random=12',
//       'videoId': '6jP9g-5mNkY',
//     },
//     {
//       'title': 'State Management in Flutter - Riverpod vs Bloc',
//       'channel': 'The Flutter Way',
//       'views': '421K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
//       'duration': '36:20',
//       'channelImage': 'https://picsum.photos/50/50?random=13',
//       'videoId': 'dnW0NunWBTM',
//     },
//     {
//       'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
//       'channel': 'Flutter UI',
//       'views': '187K views',
//       'time': '1 day ago',
//       'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
//       'duration': '29:10',
//       'channelImage': 'https://picsum.photos/50/50?random=14',
//       'videoId': 'VPvVD8t02U8',
//     },
//     {
//       'title': 'Flutter Navigation & Routing Complete Guide',
//       'channel': 'Flutter Mastery',
//       'views': '245K views',
//       'time': '4 days ago',
//       'thumbnail': 'https://i.ytimg.com/vi/1ukSR1GRtMU/maxresdefault.jpg',
//       'duration': '41:25',
//       'channelImage': 'https://picsum.photos/50/50?random=15',
//       'videoId': '1ukSR1GRtMU',
//     },
//     {
//       'title': 'Flutter Responsive Design Tutorial',
//       'channel': 'Responsive Dev',
//       'views': '189K views',
//       'time': '2 weeks ago',
//       'thumbnail': 'https://i.ytimg.com/vi/F1vC8Kxg3U8/maxresdefault.jpg',
//       'duration': '33:45',
//       'channelImage': 'https://picsum.photos/50/50?random=16',
//       'videoId': 'F1vC8Kxg3U8',
//     },
//     {
//       'title': 'Flutter Testing - Unit, Widget, Integration Tests',
//       'channel': 'Test With Flutter',
//       'views': '156K views',
//       'time': '3 weeks ago',
//       'thumbnail': 'https://i.ytimg.com/vi/HFv3XktHmL8/maxresdefault.jpg',
//       'duration': '38:15',
//       'channelImage': 'https://picsum.photos/50/50?random=17',
//       'videoId': 'HFv3XktHmL8',
//     },
//     {
//       'title': 'Flutter Web Development - Complete Guide',
//       'channel': 'Web Flutter',
//       'views': '278K views',
//       'time': '5 days ago',
//       'thumbnail': 'https://i.ytimg.com/vi/YX0yOCuE-mo/maxresdefault.jpg',
//       'duration': '47:30',
//       'channelImage': 'https://picsum.photos/50/50?random=18',
//       'videoId': 'YX0yOCuE-mo',
//     },
//     {
//       'title': 'Flutter State Management with Provider',
//       'channel': 'Provider Pro',
//       'views': '312K views',
//       'time': '1 month ago',
//       'thumbnail': 'https://i.ytimg.com/vi/vvX09_mAeRw/maxresdefault.jpg',
//       'duration': '35:20',
//       'channelImage': 'https://picsum.photos/50/50?random=19',
//       'videoId': 'vvX09_mAeRw',
//     },
//   ];

//   final List<Map<String, dynamic>> shorts = [
//     {
//       'title': 'Amazing Flutter Animation',
//       'views': '125K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=6',
//       'videoId': 'x0uinJvhNxI',
//     },
//     {
//       'title': 'Quick Coding Tips',
//       'views': '89K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=7',
//       'videoId': 'vqPG1tU6-c0',
//     },
//     {
//       'title': 'Flutter Widget Magic',
//       'views': '156K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=8',
//       'videoId': '6jP9g-5mNkY',
//     },
//     {
//       'title': 'Mobile Development',
//       'views': '78K views',
//       'thumbnail': 'https://picsum.photos/180/320?random=9',
//       'videoId': 'dnW0NunWBTM',
//     },
//   ];

//   // Function to play video
//   void _playVideo(Map<String, dynamic> video) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => VideoPlayerScreen(
//           videoId: video['videoId'],
//           videoTitle: video['title'],
//           channelName: video['channel'],
//            title: video["title"], 
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: CustomScrollView(
//         controller: _scrollController,
//         slivers: [
//           // YouTube-style Categories Tab Bar with Icons
//           SliverToBoxAdapter(
//             child: Container(
//               height: 56,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: categories.length,
//                 itemBuilder: (context, index) {
//                   final category = categories[index];
//                   final isActive = activeCategory == category['name'];
                  
//                   return Container(
//                     margin: const EdgeInsets.only(right: 8),
//                     child: ElevatedButton.icon(
//                       onPressed: () {
//                         setState(() {
//                           activeCategory = category['name'];
//                         });
//                       },
//                       icon: Icon(
//                         category['icon'],
//                         size: 16,
//                         color: isActive ? Colors.black : Colors.white,
//                       ),
//                       label: Text(
//                         category['name'],
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: isActive 
//                             ? Colors.white 
//                             : Colors.grey[800],
//                         foregroundColor: isActive 
//                             ? Colors.black 
//                             : Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 6,
//                         ),
//                         elevation: 0,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),

//           // Shorts Section Header
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 24,
//                     height: 24,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.blue.shade400, Colors.red.shade400],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.play_arrow,
//                         color: Colors.white,
//                         size: 16,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   const Text(
//                     'Shorts',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Shorts Horizontal List
//           SliverToBoxAdapter(
//             child: SizedBox(
//               height: 220,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: shorts.length,
//                 itemBuilder: (context, index) {
//                   final short = shorts[index];
//                   return GestureDetector(
//                     onTap: () => _playVideo(short),
//                     child: Container(
//                       width: 120,
//                       margin: EdgeInsets.only(
//                         right: index == shorts.length - 1 ? 0 : 12,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Short thumbnail
//                           Expanded(
//                             child: Stack(
//                               children: [
//                                 Container(
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(8),
//                                     image: DecorationImage(
//                                       image: NetworkImage(short['thumbnail']),
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                 ),
//                                 // Play button overlay
//                                 Positioned.fill(
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(8),
//                                       color: Colors.black.withOpacity(0.3),
//                                     ),
//                                     child: const Center(
//                                       child: CircleAvatar(
//                                         backgroundColor: Colors.black54,
//                                         radius: 16,
//                                         child: Icon(
//                                           Icons.play_arrow,
//                                           color: Colors.white,
//                                           size: 20,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           // Short title
//                           Text(
//                             short['title'],
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w500,
//                               fontSize: 12,
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             short['views'],
//                             style: TextStyle(
//                               color: Colors.grey[400],
//                               fontSize: 11,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),

//           // Recommended Videos Section Header
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
//               child: Text(
//                 'Recommended for you',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),

//           // Videos Grid - All videos clickable with actual YouTube IDs
//           SliverList(
//             delegate: SliverChildBuilderDelegate(
//               (context, index) {
//                 final video = videos[index % videos.length];
//                 return GestureDetector(
//                   onTap: () => _playVideo(video),
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     child: Column(
//                       children: [
//                         // Thumbnail with duration and play button
//                         Stack(
//                           children: [
//                             Container(
//                               width: double.infinity,
//                               height: 200,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 image: DecorationImage(
//                                   image: NetworkImage(video['thumbnail']),
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             // YouTube-style play button overlay
//                             Positioned.fill(
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(12),
//                                   color: Colors.black.withOpacity(0.3),
//                                 ),
//                                 child: const Center(
//                                   child: CircleAvatar(
//                                     backgroundColor: Colors.black54,
//                                     radius: 24,
//                                     child: Icon(
//                                       Icons.play_arrow,
//                                       color: Colors.white,
//                                       size: 32,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             // Duration badge
//                             Positioned(
//                               bottom: 8,
//                               right: 8,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                                 decoration: BoxDecoration(
//                                   color: Colors.black87,
//                                   borderRadius: BorderRadius.circular(4),
//                                 ),
//                                 child: Text(
//                                   video['duration'],
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 12),
//                         // Video info
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 4),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // Channel avatar
//                               Container(
//                                 width: 36,
//                                 height: 36,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   image: DecorationImage(
//                                     image: NetworkImage(video['channelImage']),
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               // Title and metadata
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       video['title'],
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 14,
//                                         height: 1.3,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       video['channel'],
//                                       style: TextStyle(
//                                         color: Colors.grey[400],
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 2),
//                                     Text(
//                                       '${video['views']} • ${video['time']}',
//                                       style: TextStyle(
//                                         color: Colors.grey[400],
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               IconButton(
//                                 onPressed: () {
//                                   _showVideoOptions(video);
//                                 },
//                                 icon: const Icon(Icons.more_vert, color: Colors.white, size: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//               childCount: videos.length,
//             ),
//           ),

//           // Bottom padding
//           const SliverToBoxAdapter(
//             child: SizedBox(height: 80),
//           ),
//         ],
//       ),
//     );
//   }

//   // Show video options menu
//   void _showVideoOptions(Map<String, dynamic> video) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.grey[900],
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const SizedBox(height: 8),
//               Container(
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[600],
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               ListTile(
//                 leading: const Icon(Icons.play_arrow, color: Colors.white),
//                 title: const Text('Play now', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _playVideo(video);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.watch_later_outlined, color: Colors.white),
//                 title: const Text('Save to Watch later', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _saveToWatchLater(video);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.playlist_add, color: Colors.white),
//                 title: const Text('Save to playlist', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//               const Divider(color: Colors.grey),
//               ListTile(
//                 leading: const Icon(Icons.not_interested, color: Colors.white),
//                 title: const Text('Not interested', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.flag_outlined, color: Colors.white),
//                 title: const Text('Report', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//               const SizedBox(height: 8),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   // Save video to watch later
//   void _saveToWatchLater(Map<String, dynamic> video) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('"${video['title']}" saved to Watch Later'),
//         backgroundColor: Colors.red,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> categories = [
    {'name': 'All', 'icon': Icons.explore},
    {'name': 'Music', 'icon': Icons.music_note},
    {'name': 'Gaming', 'icon': Icons.sports_esports},
    {'name': 'Live', 'icon': Icons.live_tv},
    {'name': 'Mixes', 'icon': Icons.mic_external_on_outlined},
    {'name': 'Flutter', 'icon': Icons.flutter_dash},
    {'name': 'Comedy', 'icon': Icons.emoji_emotions},
    {'name': 'Coding', 'icon': Icons.code},
    {'name': 'Cooking', 'icon': Icons.restaurant},
    {'name': 'Travel', 'icon': Icons.travel_explore},
    {'name': 'Sports', 'icon': Icons.sports_basketball},
    {'name': 'News', 'icon': Icons.newspaper},
    {'name': 'Learning', 'icon': Icons.school},
  ];
  
  String activeCategory = 'All';
  final ScrollController _scrollController = ScrollController();

  // Mock video data with actual YouTube video IDs
  final List<Map<String, dynamic>> videos = [
    {
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },
    {
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },{
      'title': 'Flutter Tutorial for Beginners - Build iOS and Android Apps',
      'channel': 'Flutter Explained',
      'views': '152K views',
      'time': '3 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'duration': '32:15',
      'channelImage': 'https://picsum.photos/50/50?random=10',
      'videoId': 'x0uinJvhNxI',
    },
    {
      'title': 'Building a Social Media App with Flutter & Firebase',
      'channel': 'Code With Andrea',
      'views': '289K views',
      'time': '1 week ago',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'duration': '45:30',
      'channelImage': 'https://picsum.photos/50/50?random=11',
      'videoId': 'vqPG1tU6-c0',
    },
    {
      'title': 'Flutter Animations Tutorial - Create Beautiful UI',
      'channel': 'Flutter Mapp',
      'views': '134K views',
      'time': '2 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'duration': '28:45',
      'channelImage': 'https://picsum.photos/50/50?random=12',
      'videoId': '6jP9g-5mNkY',
    },
    {
      'title': 'State Management in Flutter - Riverpod vs Bloc',
      'channel': 'The Flutter Way',
      'views': '421K views',
      'time': '5 days ago',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'duration': '36:20',
      'channelImage': 'https://picsum.photos/50/50?random=13',
      'videoId': 'dnW0NunWBTM',
    },
    {
      'title': 'Build a YouTube Clone with Flutter - UI Tutorial',
      'channel': 'Flutter UI',
      'views': '187K views',
      'time': '1 day ago',
      'thumbnail': 'https://i.ytimg.com/vi/VPvVD8t02U8/maxresdefault.jpg',
      'duration': '29:10',
      'channelImage': 'https://picsum.photos/50/50?random=14',
      'videoId': 'VPvVD8t02U8',
    },
  ];

  final List<Map<String, dynamic>> shorts = [
    {
      'title': 'Amazing Flutter Animation',
      'views': '125K views',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'videoId': 'x0uinJvhNxI',
      'duration': '0:15',
    },
    {
      'title': 'Quick Coding Tips',
      'views': '89K views',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'videoId': 'vqPG1tU6-c0',
      'duration': '0:20',
    },
    {
      'title': 'Flutter Widget Magic',
      'views': '156K views',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'videoId': '6jP9g-5mNkY',
      'duration': '0:18',
    },
    {
      'title': 'Mobile Development',
      'views': '78K views',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'videoId': 'dnW0NunWBTM',
      'duration': '0:25',
    },
     {
      'title': 'Amazing Flutter Animation',
      'views': '125K views',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'videoId': 'x0uinJvhNxI',
      'duration': '0:15',
    },
    {
      'title': 'Quick Coding Tips',
      'views': '89K views',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'videoId': 'vqPG1tU6-c0',
      'duration': '0:20',
    },
    {
      'title': 'Flutter Widget Magic',
      'views': '156K views',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'videoId': '6jP9g-5mNkY',
      'duration': '0:18',
    },
    {
      'title': 'Mobile Development',
      'views': '78K views',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'videoId': 'dnW0NunWBTM',
      'duration': '0:25',
    },
 {
      'title': 'Amazing Flutter Animation',
      'views': '125K views',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'videoId': 'x0uinJvhNxI',
      'duration': '0:15',
    },
    {
      'title': 'Quick Coding Tips',
      'views': '89K views',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'videoId': 'vqPG1tU6-c0',
      'duration': '0:20',
    },
    {
      'title': 'Flutter Widget Magic',
      'views': '156K views',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'videoId': '6jP9g-5mNkY',
      'duration': '0:18',
    },
    {
      'title': 'Mobile Development',
      'views': '78K views',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'videoId': 'dnW0NunWBTM',
      'duration': '0:25',
    },
 {
      'title': 'Amazing Flutter Animation',
      'views': '125K views',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'videoId': 'x0uinJvhNxI',
      'duration': '0:15',
    },
    {
      'title': 'Quick Coding Tips',
      'views': '89K views',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'videoId': 'vqPG1tU6-c0',
      'duration': '0:20',
    },
    {
      'title': 'Flutter Widget Magic',
      'views': '156K views',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'videoId': '6jP9g-5mNkY',
      'duration': '0:18',
    },
    {
      'title': 'Mobile Development',
      'views': '78K views',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'videoId': 'dnW0NunWBTM',
      'duration': '0:25',
    },
 {
      'title': 'Amazing Flutter Animation',
      'views': '125K views',
      'thumbnail': 'https://i.ytimg.com/vi/x0uinJvhNxI/maxresdefault.jpg',
      'videoId': 'x0uinJvhNxI',
      'duration': '0:15',
    },
    {
      'title': 'Quick Coding Tips',
      'views': '89K views',
      'thumbnail': 'https://i.ytimg.com/vi/vqPG1tU6-c0/maxresdefault.jpg',
      'videoId': 'vqPG1tU6-c0',
      'duration': '0:20',
    },
    {
      'title': 'Flutter Widget Magic',
      'views': '156K views',
      'thumbnail': 'https://i.ytimg.com/vi/6jP9g-5mNkY/maxresdefault.jpg',
      'videoId': '6jP9g-5mNkY',
      'duration': '0:18',
    },
    {
      'title': 'Mobile Development',
      'views': '78K views',
      'thumbnail': 'https://i.ytimg.com/vi/dnW0NunWBTM/maxresdefault.jpg',
      'videoId': 'dnW0NunWBTM',
      'duration': '0:25',
    },

  ];

  // Function to play regular video
  void _playVideo(Map<String, dynamic> video) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(
          videoId: video['videoId'],
          videoTitle: video['title'],
          channelName: video['channel'],
        ),
      ),
    );
  }

  // Function to play shorts video
  void _playShort(Map<String, dynamic> short) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShortsPlayerScreen(
          videoId: short['videoId'],
          videoTitle: short['title'],
          views: short['views'],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // YouTube-style Categories Tab Bar with Icons
          SliverToBoxAdapter(
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isActive = activeCategory == category['name'];
                  
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          activeCategory = category['name'];
                        });
                      },
                      icon: Icon(
                        category['icon'],
                        size: 16,
                        color: isActive ? Colors.black : Colors.white,
                      ),
                      label: Text(
                        category['name'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isActive 
                            ? Colors.white 
                            : Colors.grey[800],
                        foregroundColor: isActive 
                            ? Colors.black 
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        elevation: 0,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Shorts Section Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade400, Colors.red.shade400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Shorts',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Shorts Horizontal List
          SliverToBoxAdapter(
            child: SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: shorts.length,
                itemBuilder: (context, index) {
                  final short = shorts[index];
                  return GestureDetector(
                    onTap: () => _playShort(short),
                    child: Container(
                      width: 120,
                      margin: EdgeInsets.only(
                        right: index == shorts.length - 1 ? 0 : 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Short thumbnail
                          Expanded(
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    image: DecorationImage(
                                      image: NetworkImage(short['thumbnail']),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                // Play button overlay
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.black.withOpacity(0.3),
                                    ),
                                    child: const Center(
                                      child: CircleAvatar(
                                        backgroundColor: Colors.black54,
                                        radius: 16,
                                        child: Icon(
                                          Icons.play_arrow,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // Duration badge for shorts
                                Positioned(
                                  bottom: 8,
                                  right: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.black87,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      short['duration'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Short title
                          Text(
                            short['title'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            short['views'],
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Recommended Videos Section Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Text(
                'Recommended for you',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Videos Grid
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final video = videos[index % videos.length];
                return GestureDetector(
                  onTap: () => _playVideo(video),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      children: [
                        // Thumbnail with duration and play button
                        Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(video['thumbnail']),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            // YouTube-style play button overlay
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.black.withOpacity(0.3),
                                ),
                                child: const Center(
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black54,
                                    radius: 24,
                                    child: Icon(
                                      Icons.play_arrow,
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Duration badge
                            Positioned(
                              bottom: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  video['duration'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Video info
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Channel avatar
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: NetworkImage(video['channelImage']),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Title and metadata
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      video['title'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        height: 1.3,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      video['channel'],
                                      style: TextStyle(
                                        color: Colors.grey[400],
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${video['views']} • ${video['time']}',
                                      style: TextStyle(
                                        color: Colors.grey[400],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  _showVideoOptions(video);
                                },
                                icon: const Icon(Icons.more_vert, color: Colors.white, size: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: videos.length,
            ),
          ),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 80),
          ),
        ],
      ),
    );
  }

  // Show video options menu
  void _showVideoOptions(Map<String, dynamic> video) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[600],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.play_arrow, color: Colors.white),
                title: const Text('Play now', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _playVideo(video);
                },
              ),
              ListTile(
                leading: const Icon(Icons.watch_later_outlined, color: Colors.white),
                title: const Text('Save to Watch later', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _saveToWatchLater(video);
                },
              ),
              ListTile(
                leading: const Icon(Icons.playlist_add, color: Colors.white),
                title: const Text('Save to playlist', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              const Divider(color: Colors.grey),
              ListTile(
                leading: const Icon(Icons.not_interested, color: Colors.white),
                title: const Text('Not interested', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.flag_outlined, color: Colors.white),
                title: const Text('Report', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  // Save video to watch later
  void _saveToWatchLater(Map<String, dynamic> video) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${video['title']}" saved to Watch Later'),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
// Regular Video Player Screen
class VideoPlayerScreen extends StatefulWidget {
  final String videoId;
  final String videoTitle;
  final String channelName;

  const VideoPlayerScreen({
    super.key,
    required this.videoId,
    required this.videoTitle,
    required this.channelName,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    // Initialize the YouTube player controller - REMOVED UNSUPPORTED PARAMETERS
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: true,
        captionLanguage: 'en',
        disableDragSeek: false,
        loop: false,
        forceHD: false,
        hideControls: false,
        controlsVisibleAtStart: true,
        // REMOVED: showVideoProgressIndicator, progressIndicatorColor, progressColors
        // These are set in the YoutubePlayer widget instead
      ),
    )..addListener(() {
        if (_isPlayerReady && mounted) {
          setState(() {});
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.videoTitle.length > 30
              ? '${widget.videoTitle.substring(0, 30)}...'
              : widget.videoTitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // YouTube Player
            Container(
              color: Colors.black,
              child: YoutubePlayer(
                controller: _controller,
                aspectRatio: 16 / 9,
                showVideoProgressIndicator: true, // MOVED HERE from controller flags
                progressIndicatorColor: Colors.red, // MOVED HERE
                progressColors: const ProgressBarColors( // MOVED HERE
                  playedColor: Colors.red,
                  handleColor: Colors.red,
                  backgroundColor: Colors.grey,
                  bufferedColor: Colors.grey,
                ),
                onReady: () {
                  _isPlayerReady = true;
                },
                onEnded: (data) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Video ended'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
            
            // Video Details
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Video Title
                      Text(
                        widget.videoTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      
                      // Channel Info
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[800],
                            ),
                            child: const Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.channelName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '5.2M subscribers',
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                            ),
                            child: const Text('Subscribe'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // Video Description
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '245K views • 3 days ago',
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                const Text(
                                  'Show more',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Learn how to build beautiful Flutter apps with this comprehensive tutorial. We cover everything from basic widgets to advanced state management.',
                              style: TextStyle(
                                color: Colors.white,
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
          ],
        ),
      ),
    );
  }
}

// YouTube Shorts Player Screen
class ShortsPlayerScreen extends StatefulWidget {
  final String videoId;
  final String videoTitle;
  final String views;

  const ShortsPlayerScreen({
    super.key,
    required this.videoId,
    required this.videoTitle,
    required this.views,
  });

  @override
  State<ShortsPlayerScreen> createState() => _ShortsPlayerScreenState();
}

class _ShortsPlayerScreenState extends State<ShortsPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    // Initialize the YouTube player controller for shorts
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        loop: true, // Shorts should loop
        enableCaption: true,
        captionLanguage: 'en',
        hideControls: true, // Hide controls for shorts-like experience
        controlsVisibleAtStart: false,
      ),
    )..addListener(() {
        if (_isPlayerReady && mounted) {
          setState(() {
            _isPlaying = _controller.value.isPlaying;
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Fullscreen YouTube Player for Shorts
            Positioned.fill(
              child: YoutubePlayer(
                controller: _controller,
                aspectRatio: 9 / 16, // Vertical aspect ratio for shorts
                showVideoProgressIndicator: false, // No progress bar for shorts
                onReady: () {
                  _isPlayerReady = true;
                },
              ),
            ),
            
            // Gradient overlay at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            
            // Back button
            Positioned(
              top: 16,
              left: 16,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
            
            // Video title and info at bottom
            Positioned(
              bottom: 100,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.videoTitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.views,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            
            // Right side action buttons (like YouTube Shorts)
            Positioned(
              bottom: 100,
              right: 16,
              child: Column(
                children: [
                  // Like button
                  _buildShortsActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: '125K',
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  
                  // Dislike button
                  _buildShortsActionButton(
                    icon: Icons.thumb_down_outlined,
                    label: 'Dislike',
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  
                  // Comment button
                  _buildShortsActionButton(
                    icon: Icons.comment_outlined,
                    label: '2.5K',
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  
                  // Share button
                  _buildShortsActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  
                  // More options button
                  _buildShortsActionButton(
                    icon: Icons.more_vert,
                    label: '',
                    onTap: () {},
                  ),
                ],
              ),
            ),
            
            // Play/Pause overlay
            if (!_isPlaying)
              Positioned.fill(
                child: GestureDetector(
                  onTap: () {
                    _controller.play();
                    setState(() {
                      _isPlaying = true;
                    });
                  },
                  child: Container(
                    color: Colors.black.withOpacity(0.3),
                    child: const Center(
                      child: Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 64,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildShortsActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
        if (label.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}