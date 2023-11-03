part of 'add_category_cubit.dart';

enum CategoryUpdate { initial, loading, updated, failed }

enum CategoryStatus { initial, loading, updated, failed }

extension CategoryUpdateX on CategoryUpdate {
  bool get isInitial => this == CategoryUpdate.initial;
  bool get isUpdated => this == CategoryUpdate.updated;
  bool get isLoading => this == CategoryUpdate.loading;
  bool get isFailed => this == CategoryUpdate.failed;
}

extension CategoryStatusX on CategoryStatus {
  bool get isInitial => this == CategoryStatus.initial;
  bool get isUpdated => this == CategoryStatus.updated;
  bool get isLoading => this == CategoryStatus.loading;
  bool get isFailed => this == CategoryStatus.failed;
}

final class AddCategoryState extends Equatable {
  AddCategoryState({
    this.categoryUpdate = CategoryUpdate.initial,
    this.categoryStatus = CategoryStatus.initial,
    Category? category,
    List<List<SubTask>>? listSubtasks,
    int? lastParallelIndex,
  })  : category = category ?? Category(),
        listSubtasks = listSubtasks ?? <List<SubTask>>[],
        lastParallelIndex = lastParallelIndex ?? 0;

  final Category category;
  final CategoryUpdate categoryUpdate;
  final CategoryStatus categoryStatus;
  final List<List<SubTask>> listSubtasks;
  final int lastParallelIndex;

  AddCategoryState copyWith({
    CategoryUpdate? categoryUpdate,
    CategoryStatus? categoryStatus,
    Category? category,
    List<List<SubTask>>? listSubtasks,
    int? lastParallelIndex,
  }) {
    return AddCategoryState(
      categoryUpdate: categoryUpdate ?? this.categoryUpdate,
      categoryStatus: categoryStatus ?? this.categoryStatus,
      category: category ?? this.category,
      listSubtasks: listSubtasks ?? this.listSubtasks,
      lastParallelIndex: lastParallelIndex ?? this.lastParallelIndex,
    );
  }

  @override
  List<Object> get props => [
        categoryUpdate,
        category,
        listSubtasks,
        lastParallelIndex,
        categoryStatus
      ];
}
