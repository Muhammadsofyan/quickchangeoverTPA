part of '../mold_setting_screen.dart';

class _AddMoldSheet extends HookWidget {
  const _AddMoldSheet({Key? key, this.name}) : super(key: key);
  final String? name;

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = useTextEditingController();

    nameController.text = name ?? '';

    return VStack(
      [
        12.heightBox,
        'Tambah Mold'.text.textStyle(CustomTextStyle.titleMedium).make(),
        24.heightBox,
        CustomTextField(
            onTap: () {},
            onChange: (value) {},
            textInputType: TextInputType.name,
            label: 'Nama mold',
            hint: 'Masukkan nama mold'),
        24.heightBox,
        ButtonWidget(
          text: 'Tambah mesin',
          onPressed: () {
            CustomToast.showToastSuccess('Molding baru berhasil ditambahkan');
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
