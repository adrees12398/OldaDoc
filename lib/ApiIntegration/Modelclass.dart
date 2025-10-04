class VideoModel {
  final int id;
  final String url;
  final String image;
  final List<dynamic> videoFiles; // yahan List rakho

  VideoModel({
    required this.id,
    required this.url,
    required this.image,
    required this.videoFiles,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      url: json['url'],
      image: json['image'],
      videoFiles: json['video_files'], // ye ek List hai
    );
  }
}
