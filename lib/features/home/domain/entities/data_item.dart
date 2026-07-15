import 'package:equatable/equatable.dart';

class DataItem extends Equatable {
  final String id;
  final String title;

  const DataItem({required this.id, required this.title});

  @override
  List<Object> get props => [id, title];
}
