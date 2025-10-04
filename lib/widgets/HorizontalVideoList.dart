
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:oladoc/ApiIntegration/Modelclass.dart';
import 'package:oladoc/ApiIntegration/VideoApiServices.dart';
import 'package:video_player/video_player.dart';

class _HorizontalVideoList extends StatefulWidget {
  const _HorizontalVideoList({super.key});

  @override
  State<_HorizontalVideoList> createState() => __HorizontalVideoListState();
}

class __HorizontalVideoListState extends State<_HorizontalVideoList> {
  final VideoApiServices apiServices = VideoApiServices();
  late Future<List<VideoModel>> videos;
  final PageController _pageController = PageController(viewportFraction: 0.85);
  double currentPage = 0;

  int? isPlayingIndex; // ✅ Track which index is playing
  ChewieController? _chewieController;
  VideoPlayerController? _videoPlayerController;

  @override
  void initState() {
    super.initState();
    videos = apiServices.fetchVideo('car');

    _pageController.addListener(() {
      setState(() => currentPage = _pageController.page ?? 0);
    });
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _playVideo(String url, int index) {
    // Purana dispose karo
    _chewieController?.dispose();
    _videoPlayerController?.dispose();

    _videoPlayerController = VideoPlayerController.network(url);
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true,
      looping: false,
      allowFullScreen: true,
      aspectRatio: 16 / 9,
    );

    setState(() {
      isPlayingIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return FutureBuilder<List<VideoModel>>(
      future: videos,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No videos found"));
        }

        final videoList = snapshot.data!;

        return SizedBox(
          height: screenHeight * 0.25,
          child: PageView.builder(
            controller: _pageController,
            itemCount: videoList.length,
            itemBuilder: (context, index) {
              final bool isActive = index == currentPage.round();
              final double targetScale = isActive ? 1.0 : 0.9;

              final video = videoList[index];

              return TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 300),
                tween: Tween(begin: targetScale, end: targetScale),
                builder: (context, scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: GestureDetector(
                  onTap: () {
                    final videoUrl = video.videoFiles[0]['link'];
                    _playVideo(videoUrl, index); // ✅ Play same place
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 10,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: isPlayingIndex == index && _chewieController != null
                          ? Chewie(controller: _chewieController!)
                          : Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.network(video.image, fit: BoxFit.cover),
                          Container(
                            decoration: const BoxDecoration(
                              color: Colors.black45,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(10),
                            child: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
