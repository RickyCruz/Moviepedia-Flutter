import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moviepedia/infrastructure/datasources/movie_db_datasource.dart';
import 'package:moviepedia/infrastructure/repositories/movies_repository_impl.dart';

final movieRepositoryProvider = Provider((ref) {
  return MoviesRepositoryImpl(MovieDbDatasource());
});