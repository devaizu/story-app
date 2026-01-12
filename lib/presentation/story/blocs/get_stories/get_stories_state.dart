import '../../../../data/models/story_model.dart';

sealed class GetStoriesState {
  const GetStoriesState();
}

class GetStoriesStateInitial extends GetStoriesState {
  const GetStoriesStateInitial();
}

class GetStoriesStateLoading extends GetStoriesState {
  const GetStoriesStateLoading();
}

class GetStoriesStateSuccess extends GetStoriesState {
  final List<StoryModel> stories;
  final int currentPage;
  final int lastPage;
  final bool hasMore;
  final bool isLoadingMore;
  final bool myStoriesOnly;

  const GetStoriesStateSuccess({
    required this.stories,
    required this.currentPage,
    required this.lastPage,
    required this.hasMore,
    this.isLoadingMore = false,
    this.myStoriesOnly = false,
  });

  GetStoriesStateSuccess copyWith({
    List<StoryModel>? stories,
    int? currentPage,
    int? lastPage,
    bool? hasMore,
    bool? isLoadingMore,
    bool? myStoriesOnly,
  }) {
    return GetStoriesStateSuccess(
      stories: stories ?? this.stories,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      myStoriesOnly: myStoriesOnly ?? this.myStoriesOnly,
    );
  }
}

class GetStoriesStateError extends GetStoriesState {
  final String message;

  const GetStoriesStateError(this.message);
}
