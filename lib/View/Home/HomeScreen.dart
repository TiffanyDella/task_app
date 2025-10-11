import 'package:flutter/material.dart';
import 'package:task_app/View/Home/secondsWidgets/ShareButtom.dart';
import 'package:task_app/View/appBar_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(TitleText: 'Главная', ShowLogOut: true,),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShareButtom(),
          
        ],
      ),
    );
  }
}