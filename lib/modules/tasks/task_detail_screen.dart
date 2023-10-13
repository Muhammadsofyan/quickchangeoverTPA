import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../utils/colors.dart';
import '../../utils/custom_text_style.dart';
import '../../widgets/custom_loading_widget.dart';
import '../root/cubit/screen_index_cubit.dart';
import 'cubit/task_detail_cubit.dart';

part 'widgets/detail_bar_widget.dart';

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
            BlocBuilder<TaskDetailCubit, TaskDetailState>(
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
                      8.heightBox,
                      VStack([
                        HStack(
                          [
                            state.task.category.text
                                .color(CustomColor.error400)
                                .textStyle(CustomTextStyle.labelSmall)
                                .make()
                                .pSymmetric(v: 1, h: 8)
                                .box
                                .color(CustomColor.error50)
                                .withRounded(value: 50)
                                .make(),
                            const VerticalDivider(
                              width: 1,
                              thickness: 1,
                              color: CustomColor.neutral100,
                            ).h(14).px12(),
                            'Telah selesai'
                                .text
                                .color(CustomColor.neutral500)
                                .textStyle(CustomTextStyle.bodySmall)
                                .make(),
                          ],
                          crossAlignment: CrossAxisAlignment.center,
                        ),
                        8.heightBox,
                        state.task.moldName.text
                            .textStyle(CustomTextStyle.titleMedium)
                            .make(),
                        4.heightBox,
                        state.task.item.text
                            .textStyle(CustomTextStyle.labelMedium)
                            .color(CustomColor.neutral500)
                            .make(),
                        12.heightBox,
                        'Mesin'
                            .text
                            .textStyle(CustomTextStyle.labelLarge)
                            .color(CustomColor.neutral500)
                            .make(),
                        4.heightBox,
                        state.task.machine.text
                            .textStyle(CustomTextStyle.labelLarge)
                            .color(CustomColor.neutral900)
                            .make(),
                        12.heightBox,
                        HStack([
                          VStack([
                            'Dimulai pukul'
                                .text
                                .textStyle(CustomTextStyle.labelLarge)
                                .color(CustomColor.neutral500)
                                .make(),
                            4.heightBox,
                            '10:00 - 12.00' //TODO: time
                                .text
                                .textStyle(CustomTextStyle.labelLarge)
                                .color(CustomColor.neutral900)
                                .make(),
                          ]).expand(),
                          VStack([
                            'Catatan waktu'
                                .text
                                .textStyle(CustomTextStyle.labelLarge)
                                .color(CustomColor.neutral500)
                                .make(),
                            4.heightBox,
                            '10:15 - 12.20'
                                .text
                                .textStyle(CustomTextStyle.labelLarge)
                                .color(CustomColor.blue500)
                                .make(),
                          ]).expand(),
                        ]),
                      ])
                          .box
                          .p12
                          .withRounded(value: 16)
                          .border(color: CustomColor.neutral100)
                          .make()
                          .p16(),
                      BlocBuilder<ScreenIndexCubit, ScreenIndexState>(
                        builder: (context, state) {
                          return _DetailBarWidget(index: cubit.state.index!);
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
