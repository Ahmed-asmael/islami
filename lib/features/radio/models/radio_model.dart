class RadioModel {
  final String title;
  bool isPlaying;
  bool isMuted;

  RadioModel({
    required this.title,
    this.isPlaying = false,
    this.isMuted = false,
  });
}