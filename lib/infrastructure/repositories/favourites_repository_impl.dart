import 'package:moviepedia/domain/datasources/favourites_datasource.dart';
import 'package:moviepedia/domain/entities/movie.dart';
import 'package:moviepedia/domain/repositories/favourites_repository.dart';

class FavouritesRepositoryImpl extends FavouritesRepository {

  final FavouritesDatasource datasource;

  FavouritesRepositoryImpl({required this.datasource});

  @override
  Future<bool> isMovieFavorite(int movieId) {
    return datasource.isMovieFavorite(movieId);
  }

  @override
  Future<List<Movie>> loadFavoritesMovies({int limit = 10, offset = 0}) {
    return datasource.loadFavoritesMovies(limit: limit, offset: offset);
  }

  @override
  Future<void> toggleFavorite(Movie movie) {
    return datasource.toggleFavorite(movie);
  }
}