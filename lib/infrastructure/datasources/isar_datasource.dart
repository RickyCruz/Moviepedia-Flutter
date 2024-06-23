import 'package:isar/isar.dart';
import 'package:moviepedia/domain/datasources/favourites_datasource.dart';
import 'package:moviepedia/domain/entities/movie.dart';
import 'package:path_provider/path_provider.dart';

class IsarDatasource extends FavouritesDatasource {
  late Future<Isar> db;

  IsarDatasource() {
    db = openDB();
  }

  Future<Isar> openDB() async {
    final dir = await getApplicationDocumentsDirectory();

    if (Isar.instanceNames.isEmpty) {
      return await Isar.open(
        [MovieSchema],
        inspector: true,
        directory: dir.path,
      );
    }

    return Future.value(Isar.getInstance());
  }

  @override
  Future<bool> isMovieFavorite(int movieId) async {
    final isar = await db;
    final Movie? favourite = await isar.movies.filter().idEqualTo(movieId).findFirst();

    return favourite != null;
  }

  @override
  Future<List<Movie>> loadFavoritesMovies({int limit = 10, offset = 0}) async {
    final isar = await db;

    return isar.movies.where().offset(offset).limit(limit).findAll();
  }

  @override
  Future<void> toggleFavorite(Movie movie) async {
    final isar = await db;

    final favourite = await isar.movies.filter().idEqualTo(movie.id).findFirst();

    if (favourite != null) {
      isar.writeTxnSync(() => isar.movies.deleteSync(favourite.isarId!));
      return;
    }

    isar.writeTxnSync(() => isar.movies.putSync(movie));
  }
}