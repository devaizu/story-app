import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/story_remote_datasource.dart';
import 'create_story_event.dart';
import 'create_story_state.dart';

class CreateStoryBloc extends Bloc<CreateStoryEvent, CreateStoryState> {
  final StoryRemoteDatasource _datasource;

  CreateStoryBloc(this._datasource) : super(const CreateStoryStateInitial()) {
    on<CreateStory>(_onCreate);
  }

  Future<void> _onCreate(CreateStory event, Emitter<CreateStoryState> emit) async {
    emit(const CreateStoryStateLoading());

    final result = await _datasource.createStory(
      title: event.title,
      content: event.content,
      image: event.image,
    );

    result.fold(
      (error) => emit(CreateStoryStateError(error)),
      (story) => emit(CreateStoryStateSuccess(story)),
    );
  }
}
