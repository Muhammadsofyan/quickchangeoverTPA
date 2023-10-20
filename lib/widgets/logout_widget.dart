import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:go_router/go_router.dart';
import 'package:velocity_x/velocity_x.dart';

import '../modules/auth/cubit/logout_cubit.dart';
import '../utils/colors.dart';
import '../utils/custom_text_style.dart';
import '../utils/custom_toast.dart';
import 'basic_dialog.dart';

class LogoutWidget extends StatelessWidget {
  const LogoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      alignmentOffset: const Offset(-80, 0),
      builder:
          (BuildContext context, MenuController controller, Widget? child) {
        return IconButton(
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          icon: const Icon(Boxicons.bx_menu_alt_right,
              size: 24, color: CustomColor.neutral500),
        );
      },
      style: MenuStyle(
        padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
          EdgeInsets.zero,
        ),
      ),
      menuChildren: List<MenuItemButton>.generate(
        1,
        (int index) => MenuItemButton(
          onPressed: () {
            showDialog(
                context: context,
                builder: (context) {
                  return BlocProvider(
                    create: (context) => LogoutCubit(),
                    child: const _LogoutDialog(),
                  );
                });
          },
          leadingIcon: const Icon(
            Boxicons.bx_log_out_circle,
            size: 20,
            color: CustomColor.neutral500,
          ),
          child: Text('Log out',
                  style: CustomTextStyle.bodySmall
                      .copyWith(color: CustomColor.neutral500))
              .pOnly(right: 16),
        ),
      ),
    );
  }
}

class _LogoutDialog extends StatelessWidget {
  const _LogoutDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) {
        switch (state.logoutStatus) {
          case LogoutStatus.failed:
            CustomToast.showToastError(
                'Terjadi masalah, mohon coba beberapa saat lagi');
            break;
          case LogoutStatus.success:
            CustomToast.showToastSuccess('Berhasil logout');
            GoRouter.of(context).goNamed('login');
            break;
          default:
        }
      },
      child: BasicDialog(
        title: 'Logout',
        desc: 'Apakah anda yakin ingin keluar?',
        onOk: () async {
          await context.read<LogoutCubit>().logout();
        },
        okButtonText: 'Ya',
        onCancel: () {
          GoRouter.of(context).pop();
        },
      ),
    );
  }
}
