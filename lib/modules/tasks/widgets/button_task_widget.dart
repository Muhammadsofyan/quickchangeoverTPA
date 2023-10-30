part of '../task_detail_screen.dart';

class _ButtonTaskWidget extends StatelessWidget {
  const _ButtonTaskWidget(
      {Key? key,
      required this.subtasks,
      required this.taskUuid,
      required this.taskName})
      : super(key: key);
  final List<UserSubTask> subtasks;
  final String taskUuid;
  final String taskName;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<CancelTaskCubit>();
    final tCubit = context.watch<TaskDetailCubit>();
    final sCubit = context.watch<SubtaskCubit>();

    return MultiBlocListener(
      listeners: [
        BlocListener<CancelTaskCubit, CancelTaskState>(
          listenWhen: (previous, current) {
            return previous.status.isLoading && current.status.isSuccess;
          },
          listener: (context, state) {
            if (state.status.isSuccess) {
              tCubit.getTaskDetail(taskUuid: taskUuid);
            }
          },
        ),
        BlocListener<SubtaskCubit, SubtaskState>(
          listenWhen: (previous, current) {
            if (current.status.isLoading) {
              return true;
            }
            if (previous.status.isLoading) {
              return true;
            }
            return false;
          },
          listener: (context, state) {
            if (state.status.isSuccess) {
              GoRouter.of(context).pop();
              tCubit.getTaskDetail(taskUuid: taskUuid);
            }
            if (state.status.isFailed) {
              GoRouter.of(context).pop();
            }
            if (state.status.isLoading) {
              showDialog(
                  context: context,
                  builder: (context) {
                    return const CustomLoadingWidget();
                  });
            }
          },
        ),
      ],
      child: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          if (state.userStatus.isSuccess) {
            if (state.user != null) {
              if (state.user!.roleId == 1) {
                return HStack([
                  HStack(
                    [
                      const Icon(
                        Boxicons.bx_edit,
                        size: 20,
                        color: CustomColor.blue400,
                      ),
                      8.widthBox,
                      'Edit'.text.textStyle(CustomTextStyle.bodyMedium).make(),
                    ],
                    alignment: MainAxisAlignment.center,
                  ).expand().py12().color(CustomColor.background).onTap(() {
                    GoRouter.of(context).pushNamed('edit_task',
                        pathParameters: {
                          'uuid': taskUuid
                        },
                        queryParameters: {
                          'isFromDetail': 'true'
                        }).then(
                        (value) => tCubit.getTaskDetail(taskUuid: taskUuid));
                  }).expand(),
                  const VerticalDivider(
                    color: CustomColor.neutral100,
                    thickness: 1,
                    width: 24,
                  ).h(24),
                  HStack(
                    [
                      const Icon(
                        Boxicons.bx_task_x,
                        size: 20,
                        color: CustomColor.warning400,
                      ),
                      8.widthBox,
                      'Cancel'
                          .text
                          .textStyle(CustomTextStyle.bodyMedium)
                          .make(),
                    ],
                    alignment: MainAxisAlignment.center,
                  ).expand().py12().color(CustomColor.background).onTap(() {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return BasicDialog(
                              title: 'Cancel/Batalkan task',
                              desc:
                                  'Apakah anda yakin ingin membatalkan task //?',
                              onOk: () {
                                GoRouter.of(context).pop();
                                cubit.cancelTask(taskUuid);
                              },
                              okButtonText: 'Ya',
                              noButtonText: 'Tidak');
                        });
                  }).expand(),
                  const VerticalDivider(
                    color: CustomColor.neutral100,
                    thickness: 1,
                  ).h(24),
                  HStack(
                    [
                      const Icon(
                        Boxicons.bx_trash_alt,
                        size: 20,
                        color: CustomColor.error400,
                      ),
                      8.widthBox,
                      'Delete'
                          .text
                          .textStyle(CustomTextStyle.bodyMedium)
                          .make(),
                    ],
                    alignment: MainAxisAlignment.center,
                  ).expand().py12().color(CustomColor.background).onTap(() {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return BasicDialog(
                              title: 'Hapus task',
                              desc: 'Apakah anda yakin ingin menghapus task ?',
                              onOk: () {
                                GoRouter.of(context).pop();
                                cubit.deleteTask(taskUuid);
                              },
                              okButtonText: 'Ya',
                              noButtonText: 'Tidak');
                        });
                  }).expand(),
                ])
                    .pSymmetric(v: 8, h: 16)
                    .box
                    .topRounded(value: 24)
                    .withShadow([CustomShadow.dropTopShadowSmall])
                    .color(CustomColor.background)
                    .make();
              } else {
                final subtaskList = subtasks.where((element) {
                  return element.roleId == state.user!.roleId;
                }).toList();
                late UserSubTask subtask;
                bool isStarted = false;
                bool isEnded = false;

                if (subtaskList.isEmpty) {
                  subtask = UserSubTask();
                } else {
                  if (subtaskList.length > 1) {
                    for (var i = 0; i < subtaskList.length; i++) {
                      subtask = UserSubTask();
                      if (subtaskList[i].endedAt.isEmptyOrNull) {
                        subtask = subtaskList[i];

                        isStarted =
                            subtaskList[i].startedAt.isNotEmptyAndNotNull;
                        isEnded = subtaskList[i].endedAt.isNotEmptyAndNotNull;
                        break;
                      }
                    }
                  } else {
                    subtask = subtaskList.first;
                    isStarted =
                        subtaskList.first.startedAt.isNotEmptyAndNotNull;
                    isEnded = subtaskList.first.endedAt.isNotEmptyAndNotNull;
                  }
                }

                final i = subtasks.indexOf(subtask);
                bool isTimeToStart = false;
                UserSubTask? subBefore;
                switch (i) {
                  case -1:
                    //not found
                    return Container();
                  case 0:
                    //is first
                    isTimeToStart = true;
                    break;
                  default:
                    if (subtask.index != null) {
                      for (var j = i - 1; j >= 0; j--) {
                        if (subtasks[j].index != subtask.index) {
                          subBefore = subtasks[j];
                          break;
                        }
                      }
                      if (subBefore == null) {
                        isTimeToStart = true;
                      } else {
                        // isTimeToStart = subBefore.endedAt.isNotEmptyAndNotNull;
                        if (subBefore.index == null) {
                          isTimeToStart =
                              subBefore.endedAt.isNotEmptyAndNotNull;
                        } else {
                          final subLastParalel = subtasks
                              .where((element) =>
                                  element.index == subBefore!.index)
                              .toList();
                          isTimeToStart = true;
                          for (var i = 0; i < subLastParalel.length; i++) {
                            if (subLastParalel[i].endedAt.isEmptyOrNull) {
                              isTimeToStart = false;
                              break;
                            }
                          }
                        }
                      }
                    } else {
                      subBefore = subtasks[i - 1];
                      if (subBefore.index == null) {
                        isTimeToStart = subBefore.endedAt.isNotEmptyAndNotNull;
                      } else {
                        final subLastParalel = subtasks
                            .where(
                                (element) => element.index == subBefore!.index)
                            .toList();
                        isTimeToStart = true;
                        for (var i = 0; i < subLastParalel.length; i++) {
                          if (subLastParalel[i].endedAt.isEmptyOrNull) {
                            isTimeToStart = false;
                            break;
                          }
                        }
                      }
                    }
                }

                if (subtask.id == -1) {
                  return Container();
                } else {
                  if (subtask.isPreparation) {
                    if (isTimeToStart) {
                      if (isStarted) {
                        if (isEnded) {
                          return Container();
                        } else {
                          return ButtonWidget(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return Dialog(
                                    backgroundColor: Colors.transparent,
                                    child: BlocProvider(
                                      create: (context) => PrepSubtaskCubit(),
                                      child: BlocBuilder<PrepSubtaskCubit,
                                              PrepSubtaskState>(
                                        builder: (context, state) {
                                          return VStack([
                                            'Akhiri ${subtask.name}'
                                                .text
                                                .textStyle(CustomTextStyle
                                                    .headlineSmall)
                                                .make(),
                                            16.heightBox,
                                            'Apakah anda yakin sudah menyelesaikan subtask ini?'
                                                .text
                                                .textStyle(
                                                    CustomTextStyle.bodyMedium)
                                                .color(CustomColor.neutral500)
                                                .maxLines(2)
                                                .make(),
                                            10.heightBox,
                                            HStack([
                                              Icon(
                                                state.cleaning
                                                    ? Boxicons
                                                        .bxs_checkbox_checked
                                                    : Boxicons.bx_checkbox,
                                                size: 24,
                                                color: state.cleaning
                                                    ? CustomColor.primary
                                                    : CustomColor.neutral500,
                                              ),
                                              8.widthBox,
                                              'Cleaning Molding'
                                                  .text
                                                  .textStyle(CustomTextStyle
                                                      .labelLarge)
                                                  .make(),
                                            ])
                                                .py(6)
                                                .color(CustomColor.background)
                                                .onTap(() {
                                              context
                                                  .read<PrepSubtaskCubit>()
                                                  .changeCleaning(
                                                      !state.cleaning);
                                            }),
                                            4.heightBox,
                                            HStack([
                                              Icon(
                                                state.checkA
                                                    ? Boxicons
                                                        .bxs_checkbox_checked
                                                    : Boxicons.bx_checkbox,
                                                size: 24,
                                                color: state.checkA
                                                    ? CustomColor.primary
                                                    : CustomColor.neutral500,
                                              ),
                                              8.widthBox,
                                              'Cek Aksesoris'
                                                  .text
                                                  .textStyle(CustomTextStyle
                                                      .labelLarge)
                                                  .make(),
                                            ])
                                                .py(6)
                                                .color(CustomColor.background)
                                                .onTap(() {
                                              context
                                                  .read<PrepSubtaskCubit>()
                                                  .changeCheckA(!state.checkA);
                                            }),
                                            4.heightBox,
                                            HStack([
                                              Icon(
                                                state.checkB
                                                    ? Boxicons
                                                        .bxs_checkbox_checked
                                                    : Boxicons.bx_checkbox,
                                                size: 24,
                                                color: state.checkB
                                                    ? CustomColor.primary
                                                    : CustomColor.neutral500,
                                              ),
                                              8.widthBox,
                                              'Cek Kebocoran Cooling'
                                                  .text
                                                  .textStyle(CustomTextStyle
                                                      .labelLarge)
                                                  .make(),
                                            ])
                                                .py(6)
                                                .color(CustomColor.background)
                                                .onTap(() {
                                              context
                                                  .read<PrepSubtaskCubit>()
                                                  .changeCheckB(!state.checkB);
                                            }),
                                            18.heightBox,
                                            HStack([
                                              const SizedBox().expand(),
                                              'Batal'
                                                  .text
                                                  .textStyle(CustomTextStyle
                                                      .labelLarge)
                                                  .color(CustomColor.primary)
                                                  .make()
                                                  .pSymmetric(v: 10, h: 12)
                                                  .color(CustomColor.background)
                                                  .onTap(() {
                                                GoRouter.of(context).pop();
                                              }),
                                              8.widthBox,
                                              'Akhiri subtask'
                                                  .text
                                                  .textStyle(CustomTextStyle
                                                      .labelLarge)
                                                  .color((state.checkB &&
                                                          state.checkA &&
                                                          state.cleaning)
                                                      ? CustomColor.primary
                                                      : CustomColor.neutral500)
                                                  .make()
                                                  .pSymmetric(v: 10, h: 12)
                                                  .color(CustomColor.background)
                                                  .onTap(() {
                                                if (state.checkB &&
                                                    state.checkA &&
                                                    state.cleaning) {
                                                  GoRouter.of(context)
                                                      .pop(true);
                                                }
                                              }),
                                            ]),
                                          ]);
                                        },
                                      )
                                          .p24()
                                          .box
                                          .withRounded(value: 28)
                                          .color(CustomColor.background)
                                          .make(),
                                    ),
                                  );
                                },
                              ).then((value) {
                                if (value == true) {
                                  sCubit.endSubtask(subtaskUuid: subtask.uuid);
                                } else {}
                              });
                            },
                            text: 'Akhiri ${subtask.name}',
                          ).p12();
                        }
                      } else {
                        return ButtonWidget(
                          onPressed: () {
                            sCubit.startSubtask(subtaskUuid: subtask.uuid);
                          },
                          text: 'Mulai ${subtask.name}',
                        ).p12();
                      }
                    } else {
                      return ButtonDisabledWidget(
                          text: 'Mulai ${subtask.name}');
                    }
                  } else {
                    if (!isEnded) {
                      if (isTimeToStart) {
                        return ButtonWidget(
                          onPressed: () {
                            if (!isStarted) {
                              if (isTimeToStart) {
                                print('isTimE to start');
                                sCubit.startSubtask(subtaskUuid: subtask.uuid);
                              }

                              //start
                            } else {
                              sCubit.endSubtask(subtaskUuid: subtask.uuid);
                              //end
                            }
                          },
                          text:
                              '${!isStarted ? 'Mulai' : 'Akhiri'} ${subtask.name}',
                        ).p12();
                      } else {
                        return ButtonDisabledWidget(
                                text: 'Mulai ${subtask.name}')
                            .p12();
                      }
                    } else {
                      return Container();
                    }
                  }
                }
              }
            }
          }
          return Container();
        },
      ),
    );
  }
}
