import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/fetch_data_usecase.dart';
import '../../domain/usecases/post_data_usecase.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final FetchDataUseCase fetchDataUseCase;
  final PostDataUseCase postDataUseCase;

  HomeBloc({
    required this.fetchDataUseCase,
    required this.postDataUseCase,
  }) : super(HomeInitial()) {
    on<FetchDataEvent>(_onFetchData);
    on<PostDataEvent>(_onPostData);
  }

  Future<void> _onFetchData(FetchDataEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final data = await fetchDataUseCase(NoParams());
      emit(HomeDataFetched(data));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onPostData(PostDataEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final data = await postDataUseCase(PostDataParams(title: event.title));
      emit(HomeDataPosted(data));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
