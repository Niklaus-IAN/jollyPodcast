import 'package:flutter/material.dart';
import 'package:jollyapp/theme/color.dart';
import 'package:provider/provider.dart';
import 'package:jollyapp/viewmodels/podcast_list_viewmodel.dart';
import 'package:jollyapp/widgets/podcast_card.dart';
import 'package:jollyapp/widgets/shimmer_loading.dart';
import 'package:jollyapp/widgets/bottom_nav_bar.dart';
import 'package:jollyapp/views/episodes/episodes_screen.dart';
import 'package:jollyapp/views/newest_episodes/newest_episodes_screen.dart';
import 'package:jollyapp/views/library/library_screen.dart';

import '../../widgets/custom_app_bar.dart';

class PodcastListScreen extends StatefulWidget {
  const PodcastListScreen({super.key});

  @override
  State<PodcastListScreen> createState() => _PodcastListScreenState();
}

class _PodcastListScreenState extends State<PodcastListScreen> {
  int _currentNavIndex = 1; // Categories is index 1

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PodcastListViewModel>().fetchPodcasts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: CustomAppBar(
        title: 'Top Podcasts',
        showBackButton: true,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Consumer<PodcastListViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) => const PodcastCardShimmer(),
            );
          }

          if (viewModel.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    viewModel.errorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => viewModel.fetchPodcasts(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (viewModel.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No podcasts available',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => viewModel.fetchPodcasts(),
            child: ListView.builder(
              itemCount: viewModel.podcasts.length,
              itemBuilder: (context, index) {
                final podcast = viewModel.podcasts[index];
                return PodcastCard(
                  podcast: podcast,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => EpisodesScreen(podcastId: podcast.id),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          if (index == 0) {
            // Navigate to NewestEpisodesScreen
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const NewestEpisodesScreen()),
            );
          } else if (index == 1) {
            // Already on Categories
            setState(() {
              _currentNavIndex = index;
            });
          } else if (index == 2) {
            // Navigate to LibraryScreen
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const LibraryScreen()),
            );
          }
        },
      ),
    );
  }
}
