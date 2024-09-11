class Video {
  final String id;
  final String name;
  final String youTubeKey;
  final DateTime publishedAt;

  Video({
    required this.id,
    required this.name,
    required this.youTubeKey,
    required this.publishedAt,
  });


  @override
  String toString() {
    return '''Video(
      id = $id,
      name = $name,
      youTubeKey = $youTubeKey,
      publishedAt = $publishedAt,
      )''';
  }
}