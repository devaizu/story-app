import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/story_remote_datasource.dart';
import '../../../../data/models/story_model.dart';
import 'get_stories_event.dart';
import 'get_stories_state.dart';

class GetStoriesBloc extends Bloc<GetStoriesEvent, GetStoriesState> {
  final StoryRemoteDatasource _datasource;

  GetStoriesBloc(this._datasource) : super(const GetStoriesStateInitial()) {
    on<GetMyStories>(_onGetMyStories);
    on<LoadMore>(_onLoadMore);
  }

  Future<void> _onGetMyStories(
    GetMyStories event,
    Emitter<GetStoriesState> emit,
  ) async {
    if (event.refresh ||
        state is GetStoriesStateInitial ||
        state is GetStoriesStateError) {
      emit(const GetStoriesStateLoading());
    }

    final result = await _datasource.getMyStories(
      page: event.page,
      myStoriesOnly: event.myStoriesOnly,
    );

    result.fold((error) => emit(GetStoriesStateError(error)), (response) {
      List<StoryModel> stories = response.data;

      // Jika load more, append ke list yang ada
      if (!event.refresh &&
          state is GetStoriesStateSuccess &&
          event.page > 1) {
        final currentState = state as GetStoriesStateSuccess;
        stories = [...currentState.stories, ...response.data];
      }

      emit(GetStoriesStateSuccess(
        stories: stories,
        currentPage: response.currentPage,
        lastPage: response.lastPage,
        hasMore: response.hasMore,
        myStoriesOnly: event.myStoriesOnly,
      ));
    });
  }

  Future<void> _onLoadMore(
    LoadMore event,
    Emitter<GetStoriesState> emit,
  ) async {
    final currentState = state;
    if (currentState is! GetStoriesStateSuccess ||
        !currentState.hasMore ||
        currentState.isLoadingMore) {
      return;
    }

    emit(currentState.copyWith(isLoadingMore: true));

    final nextPage = currentState.currentPage + 1;
    final result = await _datasource.getMyStories(
      page: nextPage,
      myStoriesOnly: currentState.myStoriesOnly,
    );

    result.fold(
      (error) => emit(currentState.copyWith(isLoadingMore: false)),
      (response) {
        final updatedStories = [...currentState.stories, ...response.data];
        emit(GetStoriesStateSuccess(
          stories: updatedStories,
          currentPage: response.currentPage,
          lastPage: response.lastPage,
          hasMore: response.hasMore,
          isLoadingMore: false,
        ));
      },
    );
  }
}
