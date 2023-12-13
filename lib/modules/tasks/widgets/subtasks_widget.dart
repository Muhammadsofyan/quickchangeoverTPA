part of '../task_detail_screen.dart';

class _SubtasksWidget extends StatelessWidget {
  const _SubtasksWidget(
      {Key? key, required this.subtasks, required this.startAt})
      : super(key: key);
  final List<UserSubTask> subtasks;
  final DateTime? startAt;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        switch (state.userStatus) {
          case UserStatus.success:
            if (state.userStatus.isSuccess) {
              if (state.user != null) {
                late List<UserSubTask> sub;
                if (state.user!.roleId == 1) {
                  sub = subtasks;
                } else {
                  sub = subtasks
                      .where((element) => element.roleId == state.user!.roleId)
                      .toList();
                }
                if (sub.isEmpty) {
                  return const OnEmptyWidget(
                    title: 'Pekerjaan kosong',
                    message: 'Anda tidak memiliki pekerjaan di task ini',
                  );
                }
                return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: sub.length,
                    itemBuilder: (context, index) {
                      double width = 1;
                      String textTimer = '';
                      DateTime? subAt;
                      DateTime? startedAt;
                      DateTime? endedAt;
                      int dif = 0;

                      final isStarted =
                          sub[index].startedAt.isNotEmptyAndNotNull;
                      final isEnded = sub[index].endedAt.isNotEmptyAndNotNull;

                      if (sub[index].startAt != null) {
                        subAt = DateTime.tryParse(sub[index].startAt!);
                      }

                      if (sub[index].isPreparation) {
                        if (subAt != null && startAt != null) {
                          final day = subAt.difference(startAt!).inDays;

                          if (day == 0) {
                            textTimer = 'h-$day';
                          } else {
                            textTimer = 'h$day';
                          }
                          // startedText =
                          //     '${DateFormat('EEEE, dd MMM - HH:mm', 'id').format(subAt)} WIB';
                        } else {
                          textTimer = 'h-';
                        }
                        width = 1;
                      } else {
                        textTimer = '${sub[index].standardTime} min';
                        width = sub[index].standardTime / 80;
                      }

                      if (isStarted) {
                        startedAt = DateTime.parse(sub[index].startedAt!);
                        if (isEnded) {
                          endedAt = DateTime.parse(sub[index].endedAt!);
                        } else {
                          endedAt = DateTime.now();
                        }

                        dif = endedAt.difference(startedAt).inMinutes;
                        if (dif.isNegative) {
                          dif = 0;
                        }
                      }

                      if (sub[index].isPreparation) {
                        return VStack([
                          8.heightBox,
                          sub[index]
                              .name
                              .text
                              .textStyle(CustomTextStyle.labelLarge)
                              .make(),
                          8.heightBox,
                          ZStack(
                            [
                              (isStarted && !isEnded)
                                  ? VxShimmer(
                                      duration:
                                          const Duration(milliseconds: 2000),
                                      count: 0,
                                      showGradient: true,
                                      gradient: const LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          CustomColor.blue50,
                                          CustomColor.blue100,
                                          CustomColor.blue50,
                                          CustomColor.blue100,
                                        ],
                                      ),
                                      child: VxBox()
                                          .withRounded(value: 50)
                                          .width(context.screenWidth)
                                          .color(CustomColor.background)
                                          .height(24)
                                          .make(),
                                    )
                                  : Container(),
                              (textTimer)
                                  .text
                                  .align(TextAlign.end)
                                  .textStyle(CustomTextStyle.labelSmall)
                                  .color(CustomColor.text)
                                  .make()
                                  .pSymmetric(v: 1, h: 8)
                                  .box
                                  .withRounded(value: 50)
                                  .alignCenterRight
                                  .width(width * context.screenWidth)
                                  .height(24)
                                  .color((isStarted && !isEnded)
                                      ? Colors.transparent
                                      : CustomColor.blue50)
                                  .make(),
                              isEnded
                                  ? (textTimer)
                                      .text
                                      .align(TextAlign.end)
                                      .textStyle(CustomTextStyle.labelSmall)
                                      .color(CustomColor.background)
                                      .make()
                                      .pSymmetric(v: 1, h: 8)
                                      .box
                                      .withRounded(value: 50)
                                      .alignCenterRight
                                      .width(context.screenWidth)
                                      .height(24)
                                      .color(CustomColor.blue500)
                                      .make()
                                  : Container(),
                            ],
                            alignment: Alignment.centerLeft,
                          ).w(context.screenWidth),
                          8.heightBox,
                          isEnded
                              ? HStack([
                                  const SizedBox().expand(),
                                  'Telah selesai'
                                      .text
                                      .textStyle(CustomTextStyle.bodySmall)
                                      .color(CustomColor.blue500)
                                      .make()
                                ]).pOnly(bottom: 8)
                              : Container(),
                        ])
                            .box
                            .withRounded(value: 8)
                            .border(color: CustomColor.neutral100)
                            .px12
                            .make()
                            .py8();
                      } else {
                        List<UserSubTask> nextSubtask = [];

                        var currentSub = subtasks.indexOf(sub[index]);
                        if (currentSub + 1 < subtasks.length) {
                          if (subtasks[currentSub + 1].isParallel) {
                            nextSubtask = subtasks
                                .where((element) =>
                                    element.index ==
                                    subtasks[currentSub + 1].index)
                                .toList();
                          } else {
                            nextSubtask.add(subtasks[currentSub + 1]);
                          }
                        }

                        return TimerContainerWidget(
                            subtask: sub[index],
                            isUserAdmin: state.user?.roleId == 1,
                            nextSubtask: nextSubtask,
                            cubit: context.read<SubtaskCubit>(),
                            startAt: startAt);
                      }
                    });
              } else {
                //user not found
                return const OnErrorWidget();
              }
            } else {
              return const OnErrorWidget();
            }
          case UserStatus.loading:
            return const CustomLoadingWidget();
          default:
            return const OnErrorWidget();
        }
      },
    );
  }
}
