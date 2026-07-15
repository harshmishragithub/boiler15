import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class FetchDataEvent extends HomeEvent {}

class PostDataEvent extends HomeEvent {
  final String title;

  const PostDataEvent(this.title);

  @override
  List<Object> get props => [title];
}
