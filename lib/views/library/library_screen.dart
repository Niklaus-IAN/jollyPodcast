import 'package:flutter/material.dart';
import 'package:jollyapp/widgets/custom_app_bar.dart';
import 'package:jollyapp/widgets/bottom_nav_bar.dart';
import 'package:jollyapp/views/newest_episodes/newest_episodes_screen.dart';
import 'package:jollyapp/views/podcast_list/podcast_list_screen.dart';
import 'package:jollyapp/theme/color.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _currentNavIndex = 2; // Your Library is index 2

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: const CustomAppBar(showBackButton: true),
      body: const Center(
        child: Text(
          'No Attached Screen',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const NewestEpisodesScreen()),
            );
          } else if (index == 1) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const PodcastListScreen()),
            );
          } else {
            setState(() {
              _currentNavIndex = index;
            });
          }
        },
      ),
    );
  }
}
