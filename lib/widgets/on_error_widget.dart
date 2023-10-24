import 'package:flutter/material.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:quick_change_over/utils/colors.dart';
import 'package:quick_change_over/utils/custom_text_style.dart';
import 'package:velocity_x/velocity_x.dart';

class OnErrorWidget extends StatelessWidget {
  const OnErrorWidget({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return VStack(
      [
        const Icon(
          Boxicons.bx_error,
          size: 46,
          color: CustomColor.neutral900,
        ),
        12.heightBox,
        (message ?? 'Terjadi kesalahan, mohon coba beberapa saat lagi')
            .text
            .textStyle(CustomTextStyle.bodyMedium)
            .make(),
      ],
      alignment: MainAxisAlignment.center,
      crossAlignment: CrossAxisAlignment.center,
    ).p32().centered();
  }
}
