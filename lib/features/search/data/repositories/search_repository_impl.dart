import '../../domain/entities/search_item.dart';
import '../../domain/repositories/search_repository.dart';
import '../datasources/search_remote_data_source.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SearchItem>> searchData(String query, int page) async {
    try {
      return await remoteDataSource.searchData(query, page);
    } catch (e) {
      rethrow;
    }
  }
}
