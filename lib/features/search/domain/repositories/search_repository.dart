import '../entities/search_item.dart';

abstract class SearchRepository {
  Future<List<SearchItem>> searchData(String query, int page);
}
