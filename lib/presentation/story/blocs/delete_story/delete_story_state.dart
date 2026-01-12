sealed class DeleteStoryState {
  const DeleteStoryState();
}

class DeleteStoryStateInitial extends DeleteStoryState {
  const DeleteStoryStateInitial();
}

class DeleteStoryStateLoading extends DeleteStoryState {
  const DeleteStoryStateLoading();
}

class DeleteStoryStateSuccess extends DeleteStoryState {
  final String message;
  const DeleteStoryStateSuccess(this.message);
}

class DeleteStoryStateError extends DeleteStoryState {
  final String message;
  const DeleteStoryStateError(this.message);
}
