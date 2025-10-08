import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../ViewModel/auth/auth_provider.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key, required this.TitleText});
  final String TitleText;
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
        automaticallyImplyLeading: false,
        title: Text(TitleText),
        backgroundColor: Colors.blue,
        actions: [
          // Простая кнопка выхода
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: 'Выйти',
          ),
        ],
      );
  }

   void _logout(BuildContext context) async {
    try {
      await Provider.of<AuthProvider>(context, listen: false).signOut();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ошибка при выходе: $e'),
        ),
      );
    }
  }
}