import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:go_router/go_router.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../models/task.dart';
import '../../utils/colors.dart';
import '../../utils/custom_text_style.dart';
import '../root/cubit/screen_index_cubit.dart';

part 'widgets/detail_bar_widget.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({Key? key, required this.taskId}) : super(key: key);
  final String taskId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScreenIndexCubit(),
      child: _TaskDetailScreen(
        taskId: taskId,
      ),
    );
  }
}

class _TaskDetailScreen extends StatelessWidget {
  const _TaskDetailScreen({Key? key, required this.taskId}) : super(key: key);
  final String taskId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ScreenIndexCubit>();
    Task task = Task(
        category: 'SIMPLE',
        status: 'Telah selesai',
        name: 'CM-311 BOTTOM PLATE',
        item: 'HS FOIL KURZ TXN 360 MAGENTA 75CMX122M',
        machine: 'INJ BPR 03 JSW 220T');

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
            VStack([
              8.heightBox,
              VStack([
                HStack(
                  [
                    task.category.text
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
                task.name.text.textStyle(CustomTextStyle.titleMedium).make(),
                4.heightBox,
                task.item.text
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
                task.machine.text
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
            ])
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
