import 'package:equatable/equatable.dart';
import '../../domain/entities/data_item.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  
  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeDataFetched extends HomeState {
  final List<DataItem> data;

  const HomeDataFetched(this.data);

  @override
  List<Object> get props => [data];
}

class HomeDataPosted extends HomeState {
  final DataItem data;

  const HomeDataPosted(this.data);

  @override
  List<Object> get props => [data];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
