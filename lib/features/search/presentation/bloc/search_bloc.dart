import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../domain/usecases/search_data_usecase.dart';
import 'search_event.dart';
import 'search_state.dart';

EventTransformer<T> debounce<T>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
}

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchDataUseCase searchDataUseCase;

  SearchBloc({required this.searchDataUseCase}) : super(const SearchState()) {
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: debounce(const Duration(milliseconds: 500)),
    );
    on<LoadNextPage>(_onLoadNextPage);
  }

  Future<void> _onSearchQueryChanged(SearchQueryChanged event, Emitter<SearchState> emit) async {
    if (event.query.isEmpty) {
      return emit(state.copyWith(status: SearchStatus.initial, items: [], hasReachedMax: false, currentQuery: ''));
    }

    emit(state.copyWith(status: SearchStatus.loading, currentQuery: event.query, currentPage: 1, hasReachedMax: false));

    try {
      final items = await searchDataUseCase(SearchParams(query: event.query, page: 1));
      emit(state.copyWith(
        status: SearchStatus.success,
        items: items,
        hasReachedMax: items.isEmpty,
      ));
    } catch (e) {
      emit(state.copyWith(status: SearchStatus.failure, errorMessage: e.toString()));
    }
  }

  Future<void> _onLoadNextPage(LoadNextPage event, Emitter<SearchState> emit) async {
    if (state.hasReachedMax || state.status == SearchStatus.loading) return;

    try {
      final nextPage = state.currentPage + 1;
      final items = await searchDataUseCase(SearchParams(query: state.currentQuery, page: nextPage));
      
      if (items.isEmpty) {
        emit(state.copyWith(hasReachedMax: true));
      } else {
        emit(state.copyWith(
          status: SearchStatus.success,
          items: List.of(state.items)..addAll(items),
          currentPage: nextPage,
        ));
      }
    } catch (e) {
      emit(state.copyWith(status: SearchStatus.failure, errorMessage: e.toString()));
    }
  }
}
