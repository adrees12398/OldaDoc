
import 'package:chewie/chewie.dart' show ChewieController, Chewie;
import 'package:flutter/material.dart';
import 'package:oladoc/ApiIntegration/Modelclass.dart';
import 'package:oladoc/ApiIntegration/VideoApiServices.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';
import 'package:video_player/video_player.dart';
// ✅ apna video player screen import karna na bhoolna

class LatestHealthZone extends StatelessWidget {
  const LatestHealthZone({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    const double cardElevation = 4;
    const double cardRadius = 16;
    const double outerPadding = 6;
    const double innerPadding = 6;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(outerPadding),
        child: Card(
          elevation: cardElevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
          child: Padding(
            padding: const EdgeInsets.all(innerPadding),
            child: SizedBox(
              height: size.height * 0.35, // ✅ dynamic height
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Title
                  Padding(
                    padding: const EdgeInsets.fromLTRB(6, 10, 0, 10),
                    child: Text(
                      "Latest On HealthZone",
                      style: AppTextStyle.latestHealthZone,
                    ),
                  ),
                  // ✅ Horizontal video list
                  const Expanded(child: HorizontalVideoList()),

                  // ✅ Button
                  Center(
                    child: ElevatedButton(
                      onPressed: () => debugPrint("All Videos tapped"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEFF0F2),
                        foregroundColor: const Color(0xFF343162),
                        minimumSize: Size(size.width * 0.8, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        "All Videos & Articles",
                        style: AppTextStyle.latestHealthZone,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------
// Horizontal Video List Widget
// ---------------------------------

// class HorizontalVideoList extends StatefulWidget {
//   const HorizontalVideoList({super.key});
//
//   @override
//   State<HorizontalVideoList> createState() => _HorizontalVideoListState();
// }
class HorizontalVideoList extends StatefulWidget {
  const HorizontalVideoList({super.key});

  @override
  State<HorizontalVideoList> createState() => _HorizontalVideoListState();
}

class _HorizontalVideoListState extends State<HorizontalVideoList> {
  //ye class object ik dafa bn jai ga pher dubara du
  // final VideoApiServices apiServices = VideoApiServices();
  final VideoApiServices apiServices = VideoApiServices();

  // late Future<List<VideoModel>> videos;

  // list bny gi videoModel k liye
  late Future<List<VideoModel>> videos;

  // final PageController _pageController = PageController(viewportFraction: 0.85);

  //Viewpage k bahavior ko control krien ga
  final PageController _pageController = PageController(viewportFraction: 0.85);

  // double currentPage = 0;
  double currentPage = 0;

  // int? isPlayingIndex;

  // ye ik nullable hn jo playing video k  index  ko store krien ga
  int? isPlayingIndex;

  // ChewieController? _chewieController;
  // chewieController video_player ka wrapper hn Jo UI k liye huta hn
  ChewieController? _chewieController;


  // VideoPlayerController? _videoPlayerController;
  // ye videoplayer ka controller hn jo video ko back per controll krta hn
  VideoPlayerController? _videoPlayerController;

  @override
  void initState() {
    super.initState();

    // videos = apiServices.fetchVideo('car');
    // ye jo hamay model class ki list bnai thi osami main api say jo videos hn wo ajai gi
    videos = apiServices.fetchVideo('health');

    // _pageController.addListener(() {
    //   setState(() => currentPage = _pageController.page ?? 0);
    // });
    // current page per listener add krien ga or current page position ko update krien ga
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page ?? 0;
      });
    });
  }


  // @override
  // void dispose() {
  //   _chewieController?.dispose();
  //   _videoPlayerController?.dispose();
  //   _pageController.dispose();
  //   super.dispose();
  // }
  // memory leakage say bachana taky app samoth chaly
  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    _pageController.dispose();
    super.dispose();
  }

  // void _playVideo(String url, int index) async {
  //   try {
  //     // Purana dispose karo
  //     _chewieController?.dispose();
  //     _videoPlayerController?.dispose();
  //     // Naya controller
  //     _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(url));
  //      await _videoPlayerController!.initialize().timeout(
  //       const Duration(seconds: 10),
  //     );
  //     _chewieController = ChewieController(
  //       videoPlayerController: _videoPlayerController!,
  //       autoPlay: true,
  //       looping: false,
  //       allowFullScreen: true,
  //       aspectRatio: 16 / 9,
  //       errorBuilder: (context, errorMessage) {
  //         return Center(child: Text('Error: $errorMessage'));
  //       },
  //     );
  //     setState(() {
  //       isPlayingIndex = index;
  //     });
  //   } catch (e) {
  //     print('Error playing video: $e'); // Console mein error
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text('Failed to play video: $e')));
  //   }
  // }
  void _playVideo(String url, int index) async {
    try {
      //porany walo ko dispose kiya
      _chewieController?.dispose();
      _videoPlayerController?.dispose();

      // naya bnaya
      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(url));

      // ye dekhien ga ager videplayercontroll null na tu init kr or timer laga dy ga k 10 second k ander ander video play ho ni tu error through krdien

      await _videoPlayerController!.initialize().timeout(Duration(seconds: 10));

      _chewieController = ChewieController(
          videoPlayerController: _videoPlayerController!,
          autoPlay: true,
          looping: false,
          allowFullScreen: true,
          aspectRatio: 16 / 9,
          errorBuilder: (context, errorMessage) {
            return Center(child: Text('Error: $errorMessage'));
          }
      );
      setState(() {
        isPlayingIndex = index;
      });
    } catch (e) {
    print("Error playing Video: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to play  video: $e'))
    );
    }
  }


  @override
  Widget build(BuildContext context) {

    // final screenHeight = MediaQuery.of(context).size.height;

      // screen ki height k lehaz say khud ko adjust krien ga
    final screenHeight = MediaQuery.of(context).size.height;

      // futureBuilder check krien ga videos future k liye ye SnapShot say loading data error data
    return FutureBuilder<List<VideoModel>>(
      future: videos,
      builder: (context, snapshot) {

        // if (snapshot.connectionState == ConnectionState.waiting) {
        //   return const Center(child: CircularProgressIndicator());
        // } else if (snapshot.hasError) {
        //   return Center(child: Text("Error: ${snapshot.error}"));
        // } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        //   return const Center(child: Text("No videos found"));
        // }
         // ager loading hurahi hn tu center main loading dekhien gi
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(child: CircularProgressIndicator(),);
        }
          //
        else if(snapshot.hasError){
          return Center(child: Text("Erorr: ${snapshot.error}"));
        }
         else if(!snapshot.hasData || snapshot.data!.isEmpty){
           return const Center(child: Text("No Videos Found"));
        }

        // final videoList = snapshot.data!;
          // data ko video list main assign krta hn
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
                    print('Playing URL: $videoUrl'); // URL debug ke liye
                    _playVideo(videoUrl, index);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 10,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child:
                      isPlayingIndex == index && _chewieController != null
                          ? Align(
                        alignment:
                        Alignment.bottomCenter, // Player bottom mein
                        child: SizedBox(
                          height: screenHeight * 0.15, // Chhota size
                          child: Chewie(controller: _chewieController!),
                        ),
                      )
                          : Stack(
                        alignment:
                        Alignment.center, // Thumbnail center mein
                        children: [
                          Image.network(
                            video.image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.error),
                          ),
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
