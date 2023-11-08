part of '../task_detail_screen.dart';

class _SubtasksWidget extends StatelessWidget {
  const _SubtasksWidget(
      {Key? key, required this.subtasks, required this.startAt})
      : super(key: key);
  final List<UserSubTask> subtasks;
  final DateTime? startAt;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: subtasks.length,
        itemBuilder: (context, index) {
          double width = 1;
          double realWidth = 0;
          String textTimer = '';
          DateTime? subAt;
          DateTime? startedAt;
          DateTime? endedAt;
          int dif = 0;

          String startedText = '';
          String endedText = '';

          final isStarted = subtasks[index].startedAt.isNotEmptyAndNotNull;
          final isEnded = subtasks[index].endedAt.isNotEmptyAndNotNull;

          if (subtasks[index].startAt != null) {
            subAt = DateTime.tryParse(subtasks[index].startAt!);
          }

          if (subtasks[index].isPreparation) {
            if (subAt != null && startAt != null) {
              final day = subAt.difference(startAt!).inDays;
              textTimer = 'h$day';
              // startedText =
              //     '${DateFormat('EEEE, dd MMM - HH:mm', 'id').format(subAt)} WIB';
            } else {
              textTimer = 'h-';
            }
            width = 1;
          } else {
            textTimer = '${subtasks[index].standardTime} min';
            width = subtasks[index].standardTime / 80;
          }

          if (isStarted) {
            startedAt = DateTime.parse(subtasks[index].startedAt!);
            startedText = '${DateFormat('HH:mm').format(startedAt)} WIB';
            if (isEnded) {
              endedAt = DateTime.parse(subtasks[index].endedAt!);
              endedText = '${DateFormat('HH:mm').format(endedAt)} WIB';
            } else {
              endedAt = DateTime.now();
            }

            dif = endedAt.difference(startedAt).inMinutes;
            if (dif.isNegative) {
              dif = 0;
            }
            realWidth = dif / 80;
          }

          if (subtasks[index].isPreparation) {
            return VStack([
              8.heightBox,
              subtasks[index]
                  .name
                  .text
                  .textStyle(CustomTextStyle.labelLarge)
                  .make(),
              8.heightBox,
              ZStack(
                [
                  (isStarted && !isEnded)
                      ? VxShimmer(
                          duration: const Duration(milliseconds: 2000),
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
            return VStack([
              8.heightBox,
              subtasks[index]
                  .name
                  .text
                  .textStyle(CustomTextStyle.labelLarge)
                  .make(),
              8.heightBox,
              ZStack(
                [
                  realWidth > width
                      ? '+${dif - subtasks[index].standardTime} min'
                          .text
                          .align(TextAlign.end)
                          .textStyle(CustomTextStyle.labelSmall)
                          .color(CustomColor.text)
                          .make()
                          .pSymmetric(v: 1, h: 8)
                          .box
                          .withRounded(value: 50)
                          .width(realWidth * context.screenWidth)
                          .height(24)
                          .color(CustomColor.error100)
                          .make()
                      : Container(),
                  (isStarted && !isEnded)
                      ? VxShimmer(
                          duration: const Duration(milliseconds: 2000),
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
                              .width(width * context.screenWidth)
                              .color(CustomColor.background)
                              .height(24)
                              .make(),
                        )
                      : Container(),
                  (isStarted
                          ? (isEnded
                              ? '$dif min'
                              : ('-${subtasks[index].standardTime - dif} min'))
                          : textTimer)
                      .text
                      .align(TextAlign.end)
                      .textStyle(CustomTextStyle.labelSmall)
                      .color(CustomColor.text)
                      .make()
                      .pSymmetric(v: 1, h: 8)
                      .box
                      .withRounded(value: 50)
                      .width(width * context.screenWidth)
                      .height(24)
                      .color((isStarted && !isEnded)
                          ? Colors.transparent
                          : CustomColor.blue50)
                      .make(),
                  isStarted
                      ? ((realWidth < width)
                              ? ''
                              : '${subtasks[index].standardTime} min')
                          .text
                          .align(TextAlign.end)
                          .textStyle(CustomTextStyle.labelSmall)
                          .color(realWidth < width
                              ? CustomColor.text
                              : CustomColor.background)
                          .make()
                          .pSymmetric(v: 1, h: 8)
                          .box
                          .withRounded(value: 50)
                          .width(realWidth < width
                              ? realWidth * context.screenWidth
                              : width * context.screenWidth)
                          .height(24)
                          .color(CustomColor.blue500)
                          .make()
                      : Container(),
                ],
                alignment: Alignment.centerLeft,
              ).w(context.screenWidth),
              8.heightBox,
              HStack([
                isStarted
                    ? HStack([
                        'Dimulai pukul:'
                            .text
                            .textStyle(CustomTextStyle.bodySmall)
                            .make(),
                        4.widthBox,
                        startedText.text
                            .textStyle(CustomTextStyle.bodySmall)
                            .color(CustomColor.blue500)
                            .make(),
                      ]).pOnly(bottom: 8)
                    : Container(),
                const SizedBox().expand(),
                isEnded
                    ? HStack([
                        'Selesai pukul:'
                            .text
                            .textStyle(CustomTextStyle.bodySmall)
                            .make(),
                        4.widthBox,
                        endedText.text
                            .textStyle(CustomTextStyle.bodySmall)
                            .color(CustomColor.blue500)
                            .make(),
                      ]).pOnly(bottom: 8)
                    : Container(),
              ]),
            ])
                .box
                .withRounded(value: 8)
                .border(color: CustomColor.neutral100)
                .px12
                .make()
                .py8();
          }
        });
  }
}
