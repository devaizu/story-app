sealed class GetStoriesEvent {
  const GetStoriesEvent();
}

class GetMyStories extends GetStoriesEvent {
  final int page;
  final bool refresh;
  final bool myStoriesOnly;

  const GetMyStories({
    this.page = 1,
    this.refresh = false,
    this.myStoriesOnly = false,
  });
}

class LoadMore extends GetStoriesEvent {
  const LoadMore();
}
