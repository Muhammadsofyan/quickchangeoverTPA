import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_change_over/modules/auth/cubit/password_cubit.dart';
import 'package:quick_change_over/utils/custom_toast.dart';
import 'package:quick_change_over/widgets/basic_dialog.dart';
import 'package:quick_change_over/widgets/text_field_widget.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../utils/colors.dart';
import '../../utils/custom_text_style.dart';
import '../../widgets/button_widget.dart';
import 'widgets/edit_setting_tile_widget.dart';

part 'widgets/add_user_sheet_widget.dart';

class UserSettingScreen extends StatelessWidget {
  const UserSettingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blue50,
      floatingActionButton: FloatingActionButton(
        backgroundColor: CustomColor.primary,
        onPressed: () {
          showModalBottomSheet(
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              useSafeArea: true,
              context: context,
              builder: (context) {
                return Padding(
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: const _AddUserSheet(),
                );
              });
        },
        child: const Icon(
          Boxicons.bx_plus,
          color: CustomColor.background,
        ),
      ),
      body: SafeArea(
        child: VStack([
          HStack([
            const Icon(
              Boxicons.bx_chevron_left,
              size: 20,
              color: CustomColor.neutral500,
            ).p16().color(CustomColor.blue50).onTap(() {
              GoRouter.of(context).pop();
            }),
            'Pengaturan user'
                .text
                .textStyle(CustomTextStyle.titleMedium)
                .color(CustomColor.text)
                .make()
                .py16()
                .expand(),
            16.widthBox,
          ]),
          VStack([
            24.heightBox,
            TextField(
              // controller: vCubit.searchC,
              keyboardType: TextInputType.name,
              onChanged: (value) {},
              style: CustomTextStyle.bodyLarge,
              textAlignVertical: TextAlignVertical.center,
              onTap: () {
                // Future.delayed(const Duration(milliseconds: 400), () {
                //   scrollController.animToBottom();
                // });
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Boxicons.bx_search).pOnly(left: 8),
                prefixIconColor: CustomColor.neutral900,
                hintText: 'Cari',
                hintStyle: CustomTextStyle.bodyLarge
                    .copyWith(color: CustomColor.neutral300),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: const BorderSide(
                        color: CustomColor.neutral100, width: 1)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: const BorderSide(
                        color: CustomColor.neutral100, width: 1)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide:
                        const BorderSide(color: CustomColor.primary, width: 1)),
              ),
            ),
            16.heightBox,
            ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) {
                return EditSettingTile(
                  title: 'Nama User $index',
                  onEditTap: () {
                    showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        useSafeArea: true,
                        context: context,
                        builder: (context) {
                          return Padding(
                            padding: EdgeInsets.only(
                                bottom:
                                    MediaQuery.of(context).viewInsets.bottom),
                            child: _AddUserSheet(),
                          );
                        });
                  },
                  onDeleteTap: () {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return BasicDialog(
                              title: 'Hapus pengguna',
                              desc:
                                  'Apakah anda yakin akan menghapus akun pengguna ini?',
                              onOk: () {},
                              okButtonText: 'Hapus');
                        });
                  },
                ).pOnly(bottom: 16);
              },
            ).expand(),
          ])
              .box
              .px16
              .width(context.screenWidth)
              .topRounded(value: 24)
              .color(CustomColor.background)
              .make()
              .expand(),
        ]).h(context.screenHeight),
      ),
    );
  }
}
