import '../../domain/entities/data_item.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<DataItem>> fetchData() async {
    try {
      return await remoteDataSource.fetchData();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<DataItem> postData(String title) async {
    try {
      return await remoteDataSource.postData(title);
    } catch (e) {
      rethrow;
    }
  }
}
