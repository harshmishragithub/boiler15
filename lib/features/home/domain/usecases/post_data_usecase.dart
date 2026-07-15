import '../../../../core/usecases/usecase.dart';
import '../entities/data_item.dart';
import '../repositories/home_repository.dart';
import 'package:equatable/equatable.dart';

class PostDataUseCase implements UseCase<DataItem, PostDataParams> {
  final HomeRepository repository;

  PostDataUseCase(this.repository);

  @override
  Future<DataItem> call(PostDataParams params) async {
    return await repository.postData(params.title);
  }
}

class PostDataParams extends Equatable {
  final String title;

  const PostDataParams({required this.title});

  @override
  List<Object> get props => [title];
}
