sealed class DeleteStoryEvent {
  const DeleteStoryEvent();
}

class DeleteStory extends DeleteStoryEvent {
  final int id;

  const DeleteStory(this.id);
}
