import 'package:flutter/material.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:go_router/go_router.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../utils/colors.dart';
import '../../utils/custom_text_style.dart';
import 'widgets/edit_setting_tile_widget.dart';

class CategorySettingScreen extends StatelessWidget {
  const CategorySettingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blue50,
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
            'Pengaturan kategori'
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
              itemCount: 3,
              itemBuilder: (context, index) {
                return EditSettingTile(
                  title: 'Nama Kategori $index',
                  onEditTap: () {},
                  onDeleteTap: () {},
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
