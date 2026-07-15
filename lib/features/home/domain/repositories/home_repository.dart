import '../entities/data_item.dart';

abstract class HomeRepository {
  Future<List<DataItem>> fetchData();
  Future<DataItem> postData(String title);
}
