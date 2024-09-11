import 'package:moviepedia/domain/entities/video.dart';
import 'package:moviepedia/infrastructure/models/moviedb/moviedb_videos.dart';

class VideoMapper {
  static moviedbVideoToEntity(Result moviedbVideo) => Video(
    id: moviedbVideo.id,
    name: moviedbVideo.name,
    youTubeKey: moviedbVideo.key,
    publishedAt: moviedbVideo.publishedAt
  );
}