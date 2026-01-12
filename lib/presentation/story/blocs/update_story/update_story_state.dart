import '../../../../data/models/story_model.dart';

sealed class UpdateStoryState {
  const UpdateStoryState();
}

class UpdateStoryStateInitial extends UpdateStoryState {
  const UpdateStoryStateInitial();
}

class UpdateStoryStateLoading extends UpdateStoryState {
  const UpdateStoryStateLoading();
}

class UpdateStoryStateSuccess extends UpdateStoryState {
  final StoryModel story;
  const UpdateStoryStateSuccess(this.story);
}

class UpdateStoryStateError extends UpdateStoryState {
  final String message;
  const UpdateStoryStateError(this.message);
}
