import 'package:alham_project/config/colors.dart';
import 'package:alham_project/config/text_styles.dart';
import 'package:flutter/material.dart';

class AppBarCustom
 extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppBarCustom
  ({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.orangePrimary, // اللون البرتقالي
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.white),
        onPressed: () {
          // فتح القائمة الجانبية
          Scaffold.of(context).openDrawer();
        },
      ),
      title: Text(
        title,
        style: AppTextStyles.bold(20, Colors.white),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined, color: Colors.white),
          onPressed: () {

          },
        ),
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {

          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}