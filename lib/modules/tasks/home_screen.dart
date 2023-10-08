import 'package:flutter/material.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_change_over/utils/colors.dart';
import 'package:quick_change_over/utils/custom_text_style.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../models/task.dart';
import 'widgets/task_tile_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
          ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return TaskTileWidget(
                      task: Task(
                          category: 'SIMPLE',
                          name: 'CM-311 BOTTOM PLATE',
                          item: 'HS FOIL KURZ TXN 360 MAGENTA 75CMX122M',
                          machine: 'INJ BPR 03 JSW 220T'),
                    );
                  })
              .p16()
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
