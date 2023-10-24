import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:quick_change_over/modules/settings/cubit/user_cubit.dart';
import 'package:quick_change_over/modules/tasks/add_task/cubit/cancel_task_cubit.dart';
import 'package:quick_change_over/utils/colors.dart';
import 'package:quick_change_over/utils/custom_text_style.dart';
import 'package:quick_change_over/widgets/custom_loading_widget.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../widgets/logout_widget.dart';
import 'cubit/task_cubit.dart';
import 'widgets/task_tile_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TaskCubit(),
        ),
        BlocProvider(
          create: (context) => UserCubit(),
        ),
        BlocProvider(
          create: (context) => CancelTaskCubit(),
        ),
      ],
      child: const _HomeScreen(),
    );
  }
}

class _HomeScreen extends HookWidget {
  const _HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TaskCubit>();
    final uCubit = context.read<UserCubit>();
    bool isAdmin = false;

    useEffect(() {
      cubit.initialLoad(dateTime: DateTime.now());
      uCubit.checkUser();
      return;
    }, [cubit, uCubit]);

    return Scaffold(
      backgroundColor: CustomColor.blue50,
      floatingActionButton: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          switch (uCubit.state.userStatus) {
            case UserStatus.success:
              if (uCubit.state.user != null) {
                if (uCubit.state.user!.roleId == 1) {
                  return FloatingActionButton(
                    backgroundColor: CustomColor.primary,
                    onPressed: () async {
                      final date =
                          DateFormat('yyyy-MM-dd').format(DateTime.now());
                      GoRouter.of(context).pushNamed('add_task',
                          pathParameters: {'date': date}).then((value) {
                        cubit.initialLoad(dateTime: DateTime.now());
                      });
                    },
                    child: const Icon(
                      Boxicons.bx_plus,
                      color: CustomColor.background,
                    ),
                  );
                }
              }
              return Container();

            default:
              return Container();
          }
        },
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
            const LogoutWidget(),
          ]).p16(),
          ZStack([
            Positioned.fill(
                child: MultiBlocListener(
              listeners: [
                BlocListener<CancelTaskCubit, CancelTaskState>(
                  listener: (context, state) {
                    if (state.status.isSuccess) {
                      cubit.initialLoad(dateTime: DateTime.now());
                    }
                  },
                ),
                BlocListener<UserCubit, UserState>(
                  listener: (context, state) {
                    if (state.userStatus.isSuccess) {
                      if (state.user != null) {
                        if (state.user!.roleId == 1) {
                          isAdmin = true;
                        } else {
                          isAdmin = false;
                        }
                      } else {}
                    }
                  },
                ),
              ],
              child: BlocBuilder<UserCubit, UserState>(
                builder: (context, state) {
                  return BlocBuilder<TaskCubit, TaskState>(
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
                                  isAdmin: isAdmin,
                                  task: state.taskList[index],
                                ).pOnly(top: index == 0 ? 16 : 0);
                              }).px16();
                      }
                    },
                  );
                },
              ),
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
