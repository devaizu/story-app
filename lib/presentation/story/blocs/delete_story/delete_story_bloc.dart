import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/story_remote_datasource.dart';
import 'delete_story_event.dart';
import 'delete_story_state.dart';

class DeleteStoryBloc extends Bloc<DeleteStoryEvent, DeleteStoryState> {
  final StoryRemoteDatasource _datasource;

  DeleteStoryBloc(this._datasource) : super(const DeleteStoryStateInitial()) {
    on<DeleteStory>(_onDelete);
  }

  Future<void> _onDelete(DeleteStory event, Emitter<DeleteStoryState> emit) async {
    emit(const DeleteStoryStateLoading());

    final result = await _datasource.deleteStory(event.id);

    result.fold(
      (error) => emit(DeleteStoryStateError(error)),
      (message) => emit(DeleteStoryStateSuccess(message)),
    );
  }
}
