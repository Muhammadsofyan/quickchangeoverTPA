part of '../user_setting_screen.dart';

class _AddUserSheet extends StatelessWidget {
  const _AddUserSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PasswordCubit(),
      child: const _AddUserSheetWidget(),
    );
  }
}

class _AddUserSheetWidget extends HookWidget {
  const _AddUserSheetWidget({Key? key, this.name, this.email, this.role})
      : super(key: key);
  final String? name;
  final String? email;
  final String? role;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasswordCubit>();

    TextEditingController nameController = useTextEditingController();
    TextEditingController emailController = useTextEditingController();
    // TextEditingController passwordController = useTextEditingController();

    nameController.text = name ?? '';
    emailController.text = email ?? '';

    return VStack(
      [
        12.heightBox,
        'Tambah Pengguna'.text.textStyle(CustomTextStyle.titleMedium).make(),
        24.heightBox,
        CustomTextField(
            onTap: () {},
            onChange: (value) {},
            textInputType: TextInputType.name,
            label: 'Nama pengguna',
            hint: 'Masukkan nama pengguna'),
        24.heightBox,
        CustomTextField(
            onTap: () {},
            onChange: (value) {},
            textInputType: TextInputType.emailAddress,
            label: 'Email',
            hint: 'Masukkan email'),
        24.heightBox,
        BlocBuilder<PasswordCubit, PasswordState>(
          builder: (context, state) {
            return TextField(
              // controller: vCubit.searchC,
              keyboardType: TextInputType.visiblePassword,

              obscureText: state.obscureStatus.isHidden,
              onChanged: (value) {},
              style: CustomTextStyle.bodyLarge,
              textAlignVertical: TextAlignVertical.center,
              onTap: () {
                // Future.delayed(const Duration(milliseconds: 400), () {
                //   scrollController.animToBottom();
                // });
              },
              decoration: InputDecoration(
                labelText: 'Kata sandi',
                hintText: 'Masukkan kata sandi',
                hintStyle: CustomTextStyle.bodyLarge
                    .copyWith(color: CustomColor.neutral300),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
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
                    borderSide:
                        const BorderSide(color: CustomColor.primary, width: 1)),
              ),
            );
          },
        ),
        24.heightBox,
        DropdownButtonFormField(
          value: role,
          items: <String>['Pengguna', 'Admin'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          decoration: InputDecoration(
            labelText: 'Role',
            hintText: 'Pilih role',
            hintStyle: CustomTextStyle.bodyLarge
                .copyWith(color: CustomColor.neutral300),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                    const BorderSide(color: CustomColor.neutral100, width: 1)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                    const BorderSide(color: CustomColor.neutral100, width: 1)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                    const BorderSide(color: CustomColor.primary, width: 1)),
          ),
          onChanged: (value) {},
        ),
        24.heightBox,
        ButtonWidget(
          text: 'Tambah user',
          onPressed: () {
            CustomToast.showToastSuccess('Pengguna baru berhasil ditambahkan');
            GoRouter.of(context).pop();
          },
        ),
      ],
      axisSize: MainAxisSize.min,
    )
        .box
        .p16
        .color(CustomColor.background)
        .topRounded(value: 16)
        .make()
        .color(Colors.transparent);
  }
}
