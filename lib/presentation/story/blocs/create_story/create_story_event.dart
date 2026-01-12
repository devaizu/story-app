import 'dart:io';

sealed class CreateStoryEvent {
  const CreateStoryEvent();
}

class CreateStory extends CreateStoryEvent {
  final String title;
  final String content;
  final File? image;

  const CreateStory({
    required this.title,
    required this.content,
    this.image,
  });
}
