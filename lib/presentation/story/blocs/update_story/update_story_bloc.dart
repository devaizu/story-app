import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/story_remote_datasource.dart';
import 'update_story_event.dart';
import 'update_story_state.dart';

class UpdateStoryBloc extends Bloc<UpdateStoryEvent, UpdateStoryState> {
  final StoryRemoteDatasource _datasource;

  UpdateStoryBloc(this._datasource) : super(const UpdateStoryStateInitial()) {
    on<UpdateStory>(_onUpdate);
  }

  Future<void> _onUpdate(UpdateStory event, Emitter<UpdateStoryState> emit) async {
    emit(const UpdateStoryStateLoading());

    final result = await _datasource.updateStory(
      id: event.id,
      title: event.title,
      content: event.content,
      image: event.image,
    );

    result.fold(
      (error) => emit(UpdateStoryStateError(error)),
      (story) => emit(UpdateStoryStateSuccess(story)),
    );
  }
}
