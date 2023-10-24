import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:quick_change_over/models/task.dart';
import 'package:quick_change_over/utils/custom_toast.dart';
import 'package:quick_change_over/widgets/button_widget.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../models/sub_task.dart';
import '../../utils/colors.dart';
import '../../utils/custom_text_style.dart';
import '../../widgets/custom_loading_widget.dart';
import '../root/cubit/screen_index_cubit.dart';
import 'cubit/task_detail_cubit.dart';

part 'widgets/detail_bar_widget.dart';
part 'widgets/detail_head_widget.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({Key? key, required this.taskUuid}) : super(key: key);
  final String taskUuid;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ScreenIndexCubit(),
        ),
        BlocProvider(
          create: (context) => TaskDetailCubit(),
        ),
      ],
      child: _TaskDetailScreen(
        taskUuid: taskUuid,
      ),
    );
  }
}

class _TaskDetailScreen extends HookWidget {
  const _TaskDetailScreen({Key? key, required this.taskUuid}) : super(key: key);
  final String taskUuid;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ScreenIndexCubit>();
    final tCubit = context.watch<TaskDetailCubit>();

    useEffect(() {
      tCubit.getTaskDetail(taskUuid: taskUuid);
      return;
    }, [tCubit]);

    return Scaffold(
      backgroundColor: CustomColor.blue50,
      body: SafeArea(
        child: WillPopScope(
          onWillPop: () async {
            GoRouter.of(context).goNamed('home');
            return false;
          },
          child: VStack([
            HStack([
              const Icon(Boxicons.bx_chevron_left,
                      size: 20, color: CustomColor.neutral500)
                  .p16()
                  .color(CustomColor.blue50)
                  .onTap(() {
                GoRouter.of(context).goNamed('home');
              }),
              'Detail task'
                  .text
                  .textStyle(CustomTextStyle.titleMedium)
                  .color(CustomColor.text)
                  .make()
                  .expand(),
            ]),
            BlocConsumer<TaskDetailCubit, TaskDetailState>(
              listenWhen: (previous, current) {
                return previous.editStatus.isLoading;
              },
              listener: (context, state) {
                if (state.editStatus.isSuccess) {
                  CustomToast.showToastSuccess(
                      'Berhasil ${(state.isSnoozed ? 'mengaktifkan' : 'menonaktifkan')} snoozed');
                }
              },
              builder: (context, state) {
                switch (state.status) {
                  case TaskDetailStatus.initial:
                    return Container();
                  case TaskDetailStatus.failed:
                    return Container();
                  case TaskDetailStatus.loading:
                    return const CustomLoadingWidget().centered();
                  case TaskDetailStatus.success:
                    return VStack([
                      16.heightBox,
                      VStack([
                        VStack([
                          HStack([
                            'Snoozed Alert'
                                .text
                                .textStyle(CustomTextStyle.labelLarge)
                                .make()
                                .expand(),
                            Switch(
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              value: tCubit.state.isSnoozed,
                              activeColor: CustomColor.blue400,
                              activeTrackColor: CustomColor.blue50,
                              onChanged: (value) {
                                tCubit.changeSnoozed(
                                    taskUuid: taskUuid, isSnoozed: value);
                              },
                            ),
                          ]),
                          'Dengan menghidupkan snoozed alert, anda dapat menunda munculnya notifikasi'
                              .text
                              .textStyle(CustomTextStyle.bodyMedium)
                              .color(CustomColor.neutral500)
                              .make()
                        ])
                            .pOnly(top: 0, left: 12, right: 12, bottom: 12)
                            .box
                            .withRounded(value: 16)
                            .border(color: CustomColor.neutral100)
                            .color(CustomColor.background)
                            .make()
                            .px16(),
                        16.heightBox,
                        _DetailHeadWidget(task: state.task).px16(),
                        BlocBuilder<ScreenIndexCubit, ScreenIndexState>(
                          builder: (context, state) {
                            return _DetailBarWidget(index: cubit.state.index!);
                          },
                        ),
                        BlocBuilder<ScreenIndexCubit, ScreenIndexState>(
                          builder: (context, state) {
                            switch (cubit.state.index) {
                              case 0:
                                return Container();
                              case 1:
                                return Container();
                              case 2:
                                return _NotesWidget(
                                  subtasks: tCubit.state.task.subtasks!,
                                );
                              default:
                                return Container();
                            }
                          },
                        ),
                      ]).scrollVertical().expand(),
                      BlocBuilder<ScreenIndexCubit, ScreenIndexState>(
                        builder: (context, state) {
                          switch (cubit.state.index) {
                            case 0 || 1:
                              return ButtonWidget(
                                      onPressed: () {}, text: 'Akhiri')
                                  .p12();
                            case 2:
                              return ButtonWidget(
                                      onPressed: () {}, text: 'Tambah catatan')
                                  .p12();
                            default:
                              return Container();
                          }
                        },
                      ),
                    ]);
                  default:
                    return Container();
                }
              },
            )
                .box
                .width(context.screenWidth)
                .topRounded(value: 24)
                .color(CustomColor.background)
                .make()
                .expand(),
          ]),
        ),
      ),
    );
  }
}

class _NotesWidget extends StatelessWidget {
  const _NotesWidget({Key? key, required this.subtasks}) : super(key: key);
  final List<Subtask> subtasks;

  @override
  Widget build(BuildContext context) {
    bool isEmpty = true;
    for (var i = 0; i < subtasks.length; i++) {
      if (subtasks[i].note != '') {
        isEmpty = false;
        break;
      }
    }
    return VStack([
      'Notes'
          .text
          .textStyle(CustomTextStyle.titleMedium)
          .color(CustomColor.warning400)
          .make(),
      12.heightBox,
      isEmpty
          ? 'Belum ada catatan'
              .text
              .textStyle(CustomTextStyle.bodyMedium)
              .color(CustomColor.neutral600)
              .make()
          : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: subtasks.length,
              itemBuilder: (context, index) {
                if (subtasks[index].note != '') {
                  return VStack([
                    subtasks[index]
                        .name
                        .text
                        .textStyle(CustomTextStyle.labelLarge)
                        .color(CustomColor.neutral600)
                        .make(),
                    4.heightBox,
                    subtasks[index]
                        .note
                        .text
                        .textStyle(CustomTextStyle.bodyMedium)
                        .color(CustomColor.neutral600)
                        .make(),
                  ]);
                } else {
                  return Container();
                }
              }),
      8.heightBox,
    ])
        .box
        .color(CustomColor.warning50)
        .withRounded(value: 8)
        .p12
        .width(context.screenWidth)
        .make()
        .p12();
  }
}
