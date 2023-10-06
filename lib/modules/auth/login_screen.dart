import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_change_over/modules/auth/cubit/password_cubit.dart';
import 'package:quick_change_over/utils/custom_text_style.dart';
import 'package:quick_change_over/widgets/text_field_widget.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../utils/colors.dart';
import '../../widgets/button_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PasswordCubit(),
      child: const _LoginScreen(),
    );
  }
}

class _LoginScreen extends StatelessWidget {
  const _LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasswordCubit>();
    return Scaffold(
      backgroundColor: CustomColor.background,
      body: VStack([
        80.heightBox,
        HStack([
          Icon(
            Boxicons.bx_timer,
            size: 36,
            color: CustomColor.primary,
          ),
          8.widthBox,
          'QUICK CHANGE OVER'
              .text
              .textStyle(CustomTextStyle.labelLarge.copyWith(
                  color: CustomColor.primary, fontWeight: FontWeight.w900))
              .align(TextAlign.left)
              .maxLines(2)
              .make()
              .w(120),
        ]),
        80.heightBox,
        VStack(
          [
            'Selamat Datang'
                .text
                .textStyle(CustomTextStyle.headlineSmall)
                .make(),
            8.heightBox,
            'Masukkan email dan kata sandi Anda untuk melanjutkan'
                .text
                .textStyle(CustomTextStyle.bodyMedium)
                .color(CustomColor.neutral400)
                .make(),
            52.heightBox,
            CustomTextField(
                onTap: () {},
                onChange: (_) {},
                textInputType: TextInputType.emailAddress,
                label: 'Email',
                hint: 'Masukkan email anda'),
            32.heightBox,
            BlocConsumer<PasswordCubit, PasswordState>(
              listener: (context, state) {},
              builder: (context, state) {
                return TextField(
                  // controller: vCubit.passwordC,
                  keyboardType: TextInputType.visiblePassword,

                  obscureText: state.obscureStatus.isHidden,
                  onChanged: (value) {},
                  style: CustomTextStyle.bodyLarge,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    labelText: 'Kata sandi',
                    hintText: 'Masukkan kata sandi',
                    hintStyle: CustomTextStyle.bodyLarge
                        .copyWith(color: CustomColor.neutral300),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 16),
                    suffixIcon: Icon(
                      state.obscureStatus.isHidden
                          ? Boxicons.bxs_show
                          : Boxicons.bxs_hide,
                      color: CustomColor.neutral900,
                      size: 20,
                    ).pOnly(right: 8).onTap(() {
                      cubit.changeObscure(!cubit.state.obscureStatus.isHidden);
                    }),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: CustomColor.neutral100, width: 1)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: CustomColor.neutral100, width: 1)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: CustomColor.primary, width: 1)),
                  ),
                );
              },
            ),
            50.heightBox,
            ButtonWidget(
              onPressed: () {
                GoRouter.of(context).goNamed('home');
              },
              text: 'Login',
            ),
          ],
          alignment: MainAxisAlignment.center,
        ).expand(),
      ]).px32().h(context.screenHeight).scrollVertical(),
    );
  }
}
