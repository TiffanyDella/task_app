import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/View/MakePad/TitlePad_widget.dart';
import 'package:task_app/View/appBar_widget.dart';
import 'package:task_app/ViewModel/notepad/notepad_provider.dart';


class MakePadScreen extends StatefulWidget {
  const MakePadScreen({super.key});

  @override
  State<MakePadScreen> createState() => _MakePadScreenState();
}

class _MakePadScreenState extends State<MakePadScreen> {
   String _enteredText = '';
   String _content = '';

  void _onTitleChanged(String text) {
    setState(() {
      _enteredText = text;
    });
  }
  @override
  Widget build(BuildContext context) {
    final noteProvider = Provider.of<NoteProvider>(context);
    return Scaffold(
      appBar: AppBarWidget(TitleText: 'Создание заметки', ShowLogOut: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView( 
                child: Column(
                  children: [
                    TitlePadWidget(onTextChanged: _onTitleChanged),
                    ElevatedButton(onPressed: () async {
                      try {
                        final makeNotePade = await noteProvider.addNote(_enteredText, _content);
                      } catch (e) {
                      }
                    }, child: Text("make note"))
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}