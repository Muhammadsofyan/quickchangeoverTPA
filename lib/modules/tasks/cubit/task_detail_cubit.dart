import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/task_repository.dart';

import '../../../models/task.dart';

part 'task_detail_state.dart';

class TaskDetailCubit extends Cubit<TaskDetailState> {
  TaskDetailCubit() : super(TaskDetailState());

  final _repo = TaskRepository();

  Future<void> getTaskDetail({
    required String taskUuid,
  }) async {
    try {
      final response = await _repo.getTaskDetailR(taskId: taskUuid);

      if (response.statusCode == 200) {
        final data = response.data as Task;

        emit(state.copyWith(status: TaskDetailStatus.success, task: data));
      } else {
        emit(state.copyWith(status: TaskDetailStatus.failed));
      }
    } catch (e) {
      emit(state.copyWith(status: TaskDetailStatus.failed));
    }
  }
}
