import '../../domain/entities/search_item.dart';

class SearchItemModel extends SearchItem {
  const SearchItemModel({
    required super.id,
    required super.name,
    required super.description,
  });

  factory SearchItemModel.fromJson(Map<String, dynamic> json) {
    return SearchItemModel(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
    );
  }
}
