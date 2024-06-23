import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moviepedia/presentation/providers/favourites/favourites_repository_provider.dart';

final isFavouriteProvider = FutureProvider.family.autoDispose((ref, int movieId) {
  final favouritesRepository = ref.watch(favouritesRepositoryProvider);
  return favouritesRepository.isMovieFavorite(movieId);
});