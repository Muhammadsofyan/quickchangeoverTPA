part of 'prep_subtask_cubit.dart';

final class PrepSubtaskState extends Equatable {
  PrepSubtaskState({
    bool? cleaning,
    bool? checkA,
    bool? checkB,
  })  : cleaning = cleaning ?? false,
        checkA = checkA ?? false,
        checkB = checkB ?? false;

  final bool cleaning;
  final bool checkA;
  final bool checkB;

  PrepSubtaskState copyWith({bool? cleaning, bool? checkA, bool? checkB}) {
    return PrepSubtaskState(
        cleaning: cleaning ?? this.cleaning,
        checkA: checkA ?? this.checkA,
        checkB: checkB ?? this.checkB);
  }

  @override
  List<Object> get props => [cleaning, checkA, checkB];
}
