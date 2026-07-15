import '../../../../core/network/api_client.dart';
import '../models/search_item_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<SearchItemModel>> searchData(String query, int page);
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final ApiClient apiClient;

  SearchRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<SearchItemModel>> searchData(String query, int page) async {
    final response = await apiClient.get(
      '/search', // Replace with real endpoint
      queryParameters: {
        'q': query,
        'page': page,
      },
    );
    
    if (response.statusCode == 200) {
      final List data = response.data['results'] ?? [];
      return data.map((e) => SearchItemModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to search data');
    }
  }
}
