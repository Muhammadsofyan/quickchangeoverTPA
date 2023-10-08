import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../models/task.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_text_style.dart';

class TaskTileWidget extends StatelessWidget {
  const TaskTileWidget({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return VStack([
      task.category.text
          .color(CustomColor.error400)
          .textStyle(CustomTextStyle.labelSmall)
          .make()
          .pSymmetric(v: 1, h: 8)
          .box
          .color(CustomColor.error50)
          .margin(const EdgeInsets.only(bottom: 8))
          .withRounded(value: 50)
          .make(),
      task.name.text.textStyle(CustomTextStyle.titleMedium).make(),
      task.item.text
          .textStyle(CustomTextStyle.bodySmall)
          .color(CustomColor.neutral500)
          .make(),
      12.heightBox,
      HStack([
        const Icon(
          Icons.precision_manufacturing,
          size: 18,
        ),
        8.widthBox,
        task.machine.text
            .textStyle(CustomTextStyle.labelLarge)
            .color(CustomColor.neutral900)
            .make(),
      ]),
      12.heightBox,
      HStack([
        VStack([
          'Dimulai pukul'
              .text
              .textStyle(CustomTextStyle.labelLarge)
              .color(CustomColor.neutral500)
              .make(),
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
        .color(CustomColor.background)
        .make()
        .onTap(() {
      GoRouter.of(context)
          .goNamed('task_detail', pathParameters: {'id': task.id.toString()});
    }).pOnly(bottom: 16);
  }
}
