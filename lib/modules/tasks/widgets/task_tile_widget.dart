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
      task.moldName.text.textStyle(CustomTextStyle.titleMedium).make(),
      4.heightBox,
      task.item.text
          .textStyle(CustomTextStyle.bodySmall)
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
        .color(CustomColor.background)
        .make()
        .onTap(() {
      print('s');
      GoRouter.of(context)
          .goNamed('task_detail', pathParameters: {'uuid': task.uuid});
    }).pOnly(bottom: 16);
  }
}
