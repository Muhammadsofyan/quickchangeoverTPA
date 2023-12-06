part of '../task_detail_screen.dart';

class _NotesWidget extends StatelessWidget {
  const _NotesWidget(
      {Key? key, required this.subtasks, required this.taskNotes})
      : super(key: key);
  final List<UserSubTask> subtasks;
  final String taskNotes;

  @override
  Widget build(BuildContext context) {
    return VStack([
      taskNotes.isEmptyOrNull
          ? Container()
          : VStack([
              'Note dari Admin'
                  .text
                  .textStyle(CustomTextStyle.titleMedium)
                  .color(CustomColor.warning400)
                  .make(),
              8.heightBox,
              taskNotes.text
                  .textStyle(CustomTextStyle.bodyMedium)
                  .color(CustomColor.neutral600)
                  .make(),
            ])
              .box
              .color(CustomColor.warning50)
              .withRounded(value: 8)
              .p12
              .width(context.screenWidth)
              .make()
              .pOnly(bottom: 12),
      BlocBuilder<UserCubit, UserState>(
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
                        .where(
                            (element) => element.roleId == state.user!.roleId)
                        .toList();
                  }
                  bool isEmpty = true;
                  for (var i = 0; i < sub.length; i++) {
                    if (sub[i].note != '') {
                      isEmpty = false;
                      break;
                    }
                  }
                  return VStack([
                    12.heightBox,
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
                            itemCount: sub.length,
                            itemBuilder: (context, index) {
                              if (sub[index].note != '') {
                                return VStack([
                                  sub[index]
                                      .name
                                      .text
                                      .textStyle(CustomTextStyle.labelLarge)
                                      .color(CustomColor.neutral600)
                                      .make(),
                                  4.heightBox,
                                  sub[index]
                                      .note
                                      .text
                                      .textStyle(CustomTextStyle.bodyMedium)
                                      .color(CustomColor.neutral600)
                                      .make(),
                                  12.heightBox,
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
                      .px12
                      .width(context.screenWidth)
                      .make();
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
      ),
    ]).p12();
  }
}
