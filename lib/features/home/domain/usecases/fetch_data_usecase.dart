import '../../../../core/usecases/usecase.dart';
import '../entities/data_item.dart';
import '../repositories/home_repository.dart';

class FetchDataUseCase implements UseCase<List<DataItem>, NoParams> {
  final HomeRepository repository;

  FetchDataUseCase(this.repository);

  @override
  Future<List<DataItem>> call(NoParams params) async {
    return await repository.fetchData();
  }
}
