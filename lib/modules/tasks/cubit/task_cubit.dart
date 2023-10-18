import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/task_repository.dart';

import '../../../models/task.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskState());

  final _repo = TaskRepository();

  Future<void> loadMore({required DateTime dateTime}) async {
    emit(state.copyWith(paginationStatus: TaskPaginationStatus.loading));
    await getTaskList(page: state.page + 1, dateTime: dateTime);
  }

  Future<void> initialLoad({required DateTime dateTime}) async {
    emit(state.copyWith(status: TaskStatus.loading));
    await getTaskList(page: 1, dateTime: dateTime);
  }

  Future<void> getTaskList({
    int? page,
    required DateTime dateTime,
  }) async {
    try {
      final response =
          await _repo.getTaskListR(page: state.page, dateTime: dateTime);

      if (response.statusCode == 200) {
        final list = response.data as List<Task>;
        List<Task> currentList = state.taskList;

        if (page == 1) {
          currentList = list;
        } else {
          currentList.addAll(list);
        }

        emit(state.copyWith(
            status: TaskStatus.success,
            paginationStatus: TaskPaginationStatus.initial,
            taskList: list,
            page: page));
      } else {
        emit(state.copyWith(status: TaskStatus.failed));
      }
    } catch (e) {
      emit(state.copyWith(status: TaskStatus.failed));
    }
  }
}
