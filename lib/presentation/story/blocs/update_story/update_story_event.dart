import 'dart:io';

sealed class UpdateStoryEvent {
  const UpdateStoryEvent();
}

class UpdateStory extends UpdateStoryEvent {
  final int id;
  final String title;
  final String content;
  final File? image;

  const UpdateStory({
    required this.id,
    required this.title,
    required this.content,
    this.image,
  });
}
