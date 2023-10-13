part of 'task_detail_cubit.dart';

enum TaskDetailStatus { initial, loading, success, failed }

extension TaskDetailStatusX on TaskDetailStatus {
  bool get isTaskDetailial => this == TaskDetailStatus.initial;
  bool get isLoading => this == TaskDetailStatus.loading;
  bool get isSuccess => this == TaskDetailStatus.success;
  bool get isFailed => this == TaskDetailStatus.failed;
}

final class TaskDetailState extends Equatable {
  TaskDetailState({
    this.status = TaskDetailStatus.initial,
    Task? task,
  }) : task = task ?? Task();

  final TaskDetailStatus status;
  final Task task;

  TaskDetailState copyWith({
    TaskDetailStatus? status,
    Task? task,
  }) {
    return TaskDetailState(
      status: status ?? this.status,
      task: task ?? this.task,
    );
  }

  @override
  List<Object> get props => [status, task];
}
