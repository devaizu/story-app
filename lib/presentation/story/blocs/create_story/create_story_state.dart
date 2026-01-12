import '../../../../data/models/story_model.dart';

sealed class CreateStoryState {
  const CreateStoryState();
}

class CreateStoryStateInitial extends CreateStoryState {
  const CreateStoryStateInitial();
}

class CreateStoryStateLoading extends CreateStoryState {
  const CreateStoryStateLoading();
}

class CreateStoryStateSuccess extends CreateStoryState {
  final StoryModel story;
  const CreateStoryStateSuccess(this.story);
}

class CreateStoryStateError extends CreateStoryState {
  final String message;
  const CreateStoryStateError(this.message);
}
