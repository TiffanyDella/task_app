import 'package:flutter/material.dart';

class TitlePadWidget extends StatefulWidget {
  final ValueChanged<String> onTextChanged;
  
  const TitlePadWidget({
    super.key,
    required this.onTextChanged,
  });

  @override
  State<TitlePadWidget> createState() => _TitlePadWidgetState();
}

class _TitlePadWidgetState extends State<TitlePadWidget> {
  final _padNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _padNameController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    widget.onTextChanged(_padNameController.text);
  }

  @override
  void dispose() {
    _padNameController.removeListener(_onTextChanged);
    _padNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _padNameController,
      decoration: const InputDecoration(
        labelText: 'Label',
        hintText: 'Enter text',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.person),
      ),
    );
  }
}