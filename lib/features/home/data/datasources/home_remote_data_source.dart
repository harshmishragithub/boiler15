import '../../../../core/network/api_client.dart';
import '../models/data_item_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<DataItemModel>> fetchData();
  Future<DataItemModel> postData(String title);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiClient apiClient;

  HomeRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<DataItemModel>> fetchData() async {
    final response = await apiClient.get('/data'); // Replace with real endpoint
    if (response.statusCode == 200) {
      final List data = response.data['data'] ?? [];
      return data.map((e) => DataItemModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch data');
    }
  }

  @override
  Future<DataItemModel> postData(String title) async {
    final response = await apiClient.post('/data', data: {'title': title}); // Replace with real endpoint
    if (response.statusCode == 200 || response.statusCode == 201) {
      return DataItemModel.fromJson(response.data);
    } else {
      throw Exception('Failed to post data');
    }
  }
}
