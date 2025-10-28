import 'package:flutter/material.dart';

import '../constanses/global_constanses.dart';
import 'main_card.dart';

class MainLoginPage extends StatefulWidget {
  final String title;
  final String nameComment;
  final String passwordComment;
  final dynamic Function(String, String) onPressed;
  final double width;
  final double height;

  const MainLoginPage(
      {super.key,
      required this.title,
      required this.onPressed,
      this.nameComment = 'E-mail cím',
      this.passwordComment = 'Jelszó',
      this.width = 500,
      this.height = 500});

  @override
  State<MainLoginPage> createState() => _MainLoginPageState();
}

class _MainLoginPageState extends State<MainLoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void onPressed() async {
    await widget.onPressed(emailController.text, passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: MainCard(
          color: Colors.red,
          height: widget.height,
          width: widget.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: inputFieldPadding,
                child: TextField(
                  decoration: InputDecoration(
                    border: const UnderlineInputBorder(),
                    labelText: widget.nameComment,
                  ),
                  controller: emailController,
                ),
              ),
              Padding(
                padding: inputFieldPadding,
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: const UnderlineInputBorder(),
                    labelText: widget.passwordComment,
                  ),
                  controller: passwordController,
                ),
              ),
              Padding(
                  padding: inputFieldPadding,
                  child: ElevatedButton(
                    onPressed: onPressed,
                    child: const Text('Belépés'),
                  )),
            ],
          ),
        ));
  }
}
