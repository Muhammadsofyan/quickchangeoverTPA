import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:quick_change_over/utils/colors.dart';
import 'package:quick_change_over/utils/custom_text_style.dart';
import 'package:quick_change_over/widgets/custom_loading_widget.dart';
import 'package:velocity_x/velocity_x.dart';

import 'cubit/task_cubit.dart';
import 'widgets/task_tile_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskCubit(),
      child: const _HomeScreen(),
    );
  }
}

class _HomeScreen extends HookWidget {
  const _HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TaskCubit>();

    useEffect(() {
      cubit.initialLoad();
      return;
    });

    return Scaffold(
      backgroundColor: CustomColor.blue50,
      floatingActionButton: FloatingActionButton(
        backgroundColor: CustomColor.primary,
        onPressed: () {
          // showModalBottomSheet(
          //     isScrollControlled: true,
          //     backgroundColor: Colors.transparent,
          //     useSafeArea: true,
          //     context: context,
          //     builder: (context) {
          //       return Padding(
          //         padding: EdgeInsets.only(
          //             bottom: MediaQuery.of(context).viewInsets.bottom),
          //         child: const _AddUserSheet(),
          //       );
          //     });
        },
        child: const Icon(
          Boxicons.bx_plus,
          color: CustomColor.background,
        ),
      ),
      body: SafeArea(
        child: VStack([
          HStack([
            VStack([
              'Selamat pagi'
                  .text
                  .textStyle(CustomTextStyle.bodySmall)
                  .color(CustomColor.neutral600)
                  .make(),
              4.heightBox,
              'Alexander Graham Blurr'
                  .text
                  .textStyle(CustomTextStyle.titleMedium)
                  .make(),
            ]).expand(),
            const Icon(Boxicons.bx_menu_alt_right,
                    size: 24, color: CustomColor.neutral500)
                .p8()
                .onTap(() {}),
          ]).p16(),
          ZStack([
            Positioned.fill(child: BlocBuilder<TaskCubit, TaskState>(
              builder: (context, state) {
                switch (state.status) {
                  case TaskStatus.initial:
                    return Container();
                  case TaskStatus.failed:
                    return Container();
                  case TaskStatus.loading:
                    return const CustomLoadingWidget().centered();
                  default:
                    return ListView.builder(
                        itemCount: state.taskList.length,
                        itemBuilder: (context, index) {
                          return TaskTileWidget(
                            task: state.taskList[index],
                          ).pOnly(top: index == 0 ? 16 : 0);
                        }).px16();
                }
              },
            )),
            Positioned(
              bottom: 16,
              child: BlocBuilder<TaskCubit, TaskState>(
                builder: (context, state) {
                  if (state.paginationStatus.isLoading) {
                    return const CustomLoadingPaginationWidget()
                        .centered()
                        .w(context.screenWidth);
                  }
                  return Container();
                },
              ),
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
    );
  }
}
