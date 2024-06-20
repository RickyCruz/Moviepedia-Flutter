import 'package:moviepedia/domain/entities/movie.dart';
import 'package:moviepedia/infrastructure/models/moviedb/movie_details.dart';
import 'package:moviepedia/infrastructure/models/moviedb/moviedb.dart';

class MovieMapper {
  static Movie movieDBToEntity(MovieDB movieDB) => Movie(
    adult: movieDB.adult,
    backdropPath: (movieDB.backdropPath != '')
      ? 'https://image.tmdb.org/t/p/w500${movieDB.backdropPath}'
      : 'https://icon-library.com/images/no-picture-available-icon/no-picture-available-icon-1.jpg',
    genreIds: movieDB.genreIds.map((e) => e.toString()).toList(),
    id: movieDB.id,
    originalLanguage: movieDB.originalLanguage,
    originalTitle: movieDB.originalTitle,
    overview: movieDB.overview,
    popularity: movieDB.popularity,
    posterPath: (movieDB.posterPath != '')
      ? 'https://image.tmdb.org/t/p/w500${movieDB.posterPath}'
      : 'https://www.movienewz.com/img/films/poster-holder.jpg',
    releaseDate: movieDB.releaseDate != null ? movieDB.releaseDate! : DateTime.now(),
    title: movieDB.title,
    video: movieDB.video,
    voteAverage: movieDB.voteAverage,
    voteCount: movieDB.voteCount);

  static Movie movieDetailsToEntity(MovieDetails movieDB) => Movie(
    adult: movieDB.adult,
    backdropPath: (movieDB.backdropPath != '')
      ? 'https://image.tmdb.org/t/p/w500${movieDB.backdropPath}'
      : 'https://icon-library.com/images/no-picture-available-icon/no-picture-available-icon-1.jpg',
    genreIds: movieDB.genres.map((e) => e.name ).toList(),
    id: movieDB.id,
    originalLanguage: movieDB.originalLanguage,
    originalTitle: movieDB.originalTitle,
    overview: movieDB.overview,
    popularity: movieDB.popularity,
    posterPath: (movieDB.posterPath != '')
      ? 'https://image.tmdb.org/t/p/w500${ movieDB.posterPath }'
      : 'https://www.movienewz.com/img/films/poster-holder.jpg',
    releaseDate: movieDB.releaseDate,
    title: movieDB.title,
    video: movieDB.video,
    voteAverage: movieDB.voteAverage,
    voteCount: movieDB.voteCount
  );
}