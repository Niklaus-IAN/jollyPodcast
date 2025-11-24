import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jollyapp/viewmodels/player_viewmodel.dart';
import 'package:jollyapp/data/models/episode.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:jollyapp/theme/color.dart';
import 'package:jollyapp/widgets/bottom_nav_bar.dart';
import 'package:jollyapp/views/newest_episodes/newest_episodes_screen.dart';
import 'package:jollyapp/views/podcast_list/podcast_list_screen.dart';
import 'package:jollyapp/views/library/library_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PlayerScreen extends StatefulWidget {
  final Episode episode;

  const PlayerScreen({super.key, required this.episode});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  int _currentNavIndex = 0; // Default to Discover

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlayerViewModel>().loadEpisode(widget.episode);
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<PlayerViewModel>(
        builder: (context, viewModel, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [primaryColor, subprimaryColor],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Close button - top center
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Center(
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2.0),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          const SizedBox(height: 24),
                          // Episode Card - Dark blue with pattern
                          Container(
                            width: double.infinity,
                            height: 350,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1F3A),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Stack(
                              children: [
                                // Episode image - centered
                                if (widget.episode.pictureUrl != null)
                                  Positioned.fill(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: CachedNetworkImage(
                                        imageUrl: widget.episode.pictureUrl!,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            Container(
                                              color: const Color(0xFF1A1F3A),
                                              child: const Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              ),
                                            ),
                                        errorWidget: (context, url, error) =>
                                            Container(
                                              color: const Color(0xFF1A1F3A),
                                              child: const Icon(
                                                Icons.music_note,
                                                size: 64,
                                                color: Colors.grey,
                                              ),
                                            ),
                                      ),
                                    ),
                                  ),
                                // Podcast name overlay - top right with semi-transparent background
                                if (widget.episode.podcast != null)
                                  Positioned(
                                    top: 16,
                                    right: 16,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.25),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        widget.episode.podcast!.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Episode Title - Green (as shown in design)
                          Text(
                            widget.episode.title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 12),
                          // Episode Description
                          if (widget.episode.description != null)
                            Text(
                              widget.episode.description!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          const SizedBox(height: 32),
                          // Progress Bar
                          if (viewModel.duration.inMilliseconds > 0) ...[
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: Colors.white,
                                inactiveTrackColor: Colors.white.withOpacity(
                                  0.3,
                                ),
                                thumbColor: Colors.white,
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 6,
                                ),
                                trackHeight: 4,
                              ),
                              child: Slider(
                                value: viewModel.progress.clamp(0.0, 1.0),
                                onChanged: (value) {
                                  final newPosition = Duration(
                                    milliseconds:
                                        (value *
                                                viewModel
                                                    .duration
                                                    .inMilliseconds)
                                            .toInt(),
                                  );
                                  viewModel.seek(newPosition);
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _formatDuration(viewModel.position),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    _formatDuration(viewModel.duration),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 32),
                          // Error Message
                          if (viewModel.errorMessage != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Text(
                                viewModel.errorMessage!,
                                style: const TextStyle(color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          // Playback Controls
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {},
                                child: SvgPicture.asset(
                                  'assets/icons/backward.svg',
                                ),
                              ),
                              // Rewind 10s - Circular white button
                              GestureDetector(
                                child: SvgPicture.asset(
                                  'assets/icons/prev_ten.svg',
                                ),
                                onTap: () {
                                  final newPosition =
                                      viewModel.position -
                                      const Duration(seconds: 10);
                                  viewModel.seek(
                                    newPosition < Duration.zero
                                        ? Duration.zero
                                        : newPosition,
                                  );
                                },
                              ),
                              // Play/Pause - Large white circle
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2.0,
                                  ),
                                ),
                                child: IconButton(
                                  onPressed: viewModel.isLoading
                                      ? null
                                      : () {
                                          if (viewModel.isPlaying) {
                                            viewModel.pause();
                                          } else {
                                            viewModel.play();
                                          }
                                        },
                                  icon: viewModel.isLoading
                                      ? SizedBox(
                                          width: 32,
                                          height: 32,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  Colors.white,
                                                ),
                                          ),
                                        )
                                      : Icon(
                                          viewModel.isPlaying
                                              ? Icons.pause
                                              : Icons.play_arrow,
                                          size: 32,
                                          color: Colors.white,
                                        ),
                                ),
                              ),
                              // Forward 10s - Circular white button
                              GestureDetector(
                                child: SvgPicture.asset(
                                  'assets/icons/skip_ten.svg',
                                ),
                                onTap: () {
                                  final newPosition =
                                      viewModel.position +
                                      const Duration(seconds: 10);
                                  if (newPosition > viewModel.duration) {
                                    viewModel.seek(viewModel.duration);
                                  } else {
                                    viewModel.seek(newPosition);
                                  }
                                },
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: SvgPicture.asset(
                                  'assets/icons/fastfoward.svg',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                          // Action Buttons - Top Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildActionButton(
                                icon: Icons.queue_music,
                                label: 'Add to queue',
                              ),
                              _buildActionButton(
                                icon: Icons.favorite_border,
                                label: 'Save',
                              ),
                              _buildActionButton(
                                icon: Icons.share,
                                label: 'Share episode',
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Action Buttons - Bottom Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildActionButton(
                                icon: Icons.playlist_add,
                                label: 'Add to playlist',
                              ),
                              _buildActionButton(
                                icon: Icons.arrow_forward,
                                label: 'Go to episode page >',
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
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
          } else if (index == 2) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const LibraryScreen()),
            );
          }
        },
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, required String label}) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
