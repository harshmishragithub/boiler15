import 'package:equatable/equatable.dart';
import '../../domain/entities/search_item.dart';

enum SearchStatus { initial, loading, success, failure }

class SearchState extends Equatable {
  final SearchStatus status;
  final List<SearchItem> items;
  final bool hasReachedMax;
  final String errorMessage;
  final int currentPage;
  final String currentQuery;

  const SearchState({
    this.status = SearchStatus.initial,
    this.items = const <SearchItem>[],
    this.hasReachedMax = false,
    this.errorMessage = '',
    this.currentPage = 1,
    this.currentQuery = '',
  });

  SearchState copyWith({
    SearchStatus? status,
    List<SearchItem>? items,
    bool? hasReachedMax,
    String? errorMessage,
    int? currentPage,
    String? currentQuery,
  }) {
    return SearchState(
      status: status ?? this.status,
      items: items ?? this.items,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      currentPage: currentPage ?? this.currentPage,
      currentQuery: currentQuery ?? this.currentQuery,
    );
  }

  @override
  List<Object> get props => [status, items, hasReachedMax, errorMessage, currentPage, currentQuery];
}
