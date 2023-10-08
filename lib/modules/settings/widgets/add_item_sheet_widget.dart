part of '../item_setting_screen.dart';

class _AddItemSheet extends HookWidget {
  const _AddItemSheet({Key? key, this.name}) : super(key: key);
  final String? name;

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = useTextEditingController();

    nameController.text = name ?? '';

    return VStack(
      [
        12.heightBox,
        'Tambah Item'.text.textStyle(CustomTextStyle.titleMedium).make(),
        24.heightBox,
        CustomTextField(
            onTap: () {},
            onChange: (value) {},
            textInputType: TextInputType.name,
            label: 'Nama item',
            hint: 'Masukkan nama item'),
        24.heightBox,
        ButtonWidget(
          text: 'Tambah item',
          onPressed: () {
            CustomToast.showToastSuccess('Item berhasil ditambahkan');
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
