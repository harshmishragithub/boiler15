import '../../domain/entities/data_item.dart';

class DataItemModel extends DataItem {
  const DataItemModel({
    required super.id,
    required super.title,
  });

  factory DataItemModel.fromJson(Map<String, dynamic> json) {
    return DataItemModel(
      id: json['id'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
    };
  }
}
