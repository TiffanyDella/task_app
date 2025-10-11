import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../ViewModel/auth/auth_provider.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key, required this.TitleText, required this.ShowLogOut,});
  final String TitleText;
  final bool ShowLogOut;
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
        automaticallyImplyLeading: false,
        title: Text(TitleText),
        backgroundColor: Colors.blue,
        
        actions:  [
          ShowLogOut?
            IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: 'Выйти',
          ) : SizedBox.shrink(),
          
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