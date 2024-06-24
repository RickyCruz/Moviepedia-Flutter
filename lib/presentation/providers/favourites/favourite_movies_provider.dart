import 'dart:core';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moviepedia/domain/entities/movie.dart';
import 'package:moviepedia/domain/repositories/favourites_repository.dart';
import 'package:moviepedia/presentation/providers/favourites/favourites_repository_provider.dart';

final favoriteMoviesProvider = StateNotifierProvider<StorageMoviesNotifier, Map<int, Movie>>((ref) {
  final favouritesRepository = ref.watch(favouritesRepositoryProvider);

  return StorageMoviesNotifier(favouritesRepository: favouritesRepository);
});

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final FavouritesRepository favouritesRepository;

  StorageMoviesNotifier({
    required this.favouritesRepository
  }): super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await favouritesRepository.loadFavoritesMovies(
      offset: page * 10,
      limit: 12,
    );
    page++;

    final tempMovies = <int, Movie>{};

    for (final movie in movies) {
      tempMovies[movie.id] = movie;
    }

    state = { ...state, ...tempMovies };

    return movies;
  }

  Future<void> toggleFavourite( Movie movie ) async {
    await favouritesRepository.toggleFavorite(movie);
    final bool isMovieInFavorites = state[movie.id] != null;

    if (isMovieInFavorites) {
      state.remove(movie.id);
      state = { ...state };
    } else {
      state = { ...state, movie.id: movie };
    }
  }
}