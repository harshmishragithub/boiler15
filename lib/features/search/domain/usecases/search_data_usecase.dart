import '../../../../core/usecases/usecase.dart';
import '../entities/search_item.dart';
import '../repositories/search_repository.dart';
import 'package:equatable/equatable.dart';

class SearchDataUseCase implements UseCase<List<SearchItem>, SearchParams> {
  final SearchRepository repository;

  SearchDataUseCase(this.repository);

  @override
  Future<List<SearchItem>> call(SearchParams params) async {
    return await repository.searchData(params.query, params.page);
  }
}

class SearchParams extends Equatable {
  final String query;
  final int page;

  const SearchParams({required this.query, required this.page});

  @override
  List<Object> get props => [query, page];
}
