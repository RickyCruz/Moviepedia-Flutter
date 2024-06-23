import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moviepedia/infrastructure/datasources/isar_datasource.dart';
import 'package:moviepedia/infrastructure/repositories/favourites_repository_impl.dart';

final favouritesRepositoryProvider = Provider((ref) {
  return FavouritesRepositoryImpl(datasource: IsarDatasource());
});