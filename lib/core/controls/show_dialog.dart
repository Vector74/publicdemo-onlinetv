import 'package:flutter/material.dart';

import '../constanses/global_constanses.dart';
import 'main_card.dart';

const String defaultTitle = 'Hiba';

class ShowDialog extends StatefulWidget {
  final String message;
  final String? title;
  final String imageName;
  const ShowDialog(
      {super.key, required this.message, this.imageName = '', this.title});

  @override
  State<ShowDialog> createState() => _ShowDialogState();
}

class _ShowDialogState extends State<ShowDialog> {
  String _message = '';

  @override
  void initState() {
    super.initState();
    _message = widget.message;
  }

  List<Widget> getMessage() {
    List<Widget> result = [];
    List<String> msg = _message.split('|');
    for (var i = 0; i < msg.length; i++) {
      result.add(Padding(
        padding: inputFieldPadding,
        child: Text(
          msg[i],
          style: globalBigFont,
        ),
      ));
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: MainCard(
            color: widget.title == null
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.primary,
            height: 500,
            width: 500,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  child: Text(
                    widget.title ?? defaultTitle,
                    style: globalBoldBigFont,
                  ),
                ),
                Column(
                  children: getMessage(),
                ),
                Padding(
                    padding: inputFieldPadding,
                    child: ElevatedButton(
                        child: const Text('Rendben', style: globalBigFont),
                        onPressed: () {
                          Navigator.of(context).pop();
                        }))
              ],
            )));
  }
}
