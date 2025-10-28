import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constanses/global_constanses.dart';
import '../controls/main_card.dart';



class CoreUtil {
  static Map<String, dynamic>? _config;

  static Future<void> loadConfig() async {
    String jsonString = await rootBundle.loadString('assets/cfg/appsettings.json');
    _config = json.decode(jsonString);
  }

  static String getUrl() {
    return _config?['url'] ?? '';
  }

  static String getUser() {
    return _config?['user'] ?? '';
  }

  static String getPassword() {
    return _config?['password'] ?? '';
  }
}



Widget defaultBackButton(BuildContext context) {
  return TextButton(
    style: TextButton.styleFrom(
      textStyle: Theme.of(context).textTheme.labelLarge,
    ),
    child: const Text('Mégsem'),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );
}

Future<void> popUpWindow(BuildContext context, Widget? wTitle, double height,
    double width, List<Widget> children, List<Widget>? actions) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: wTitle,
        content: SizedBox(
            height: height,
            width: width,
            child: MainCard(
                height: height,
                width: width,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: children))),
        actions: actions ?? <Widget>[defaultBackButton(context)],
      );
    },
  );
}

class MainPopUpWindow {
  final BuildContext context;
  final Widget? title;
  final double height;
  final double width;
  final List<Widget> children;
  final List<Widget>? actions;
  const MainPopUpWindow(
      {required this.context,
      this.title = const Text('Hiba'),
      this.height = 500,
      this.width = 500,
      required this.children,
      this.actions});

  Future<void> show() {
    return popUpWindow(context, title, height, width, children, actions);
  }
}

List<Widget> getMessage(String message) {
  List<Widget> result = [];
  List<String> msg = message.split('|');
  for (var i = 0; i < msg.length; i++) {
    result.add(Padding(
      padding: inputFieldPadding,
      child: Text(msg[i]),
    ));
  }
  return result;
}

Future dialog(BuildContext context, String title, String body) async {
  await showDialog<bool>(
      context: context,
      builder: (con) => Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
            AlertDialog(
              title: Center(child: Text(title, style: globalBigFont)),
              content: Center(
                  child: Column(
                children: getMessage(body),
              )),
              actions: <Widget>[
                Center(
                  child: TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(con).textTheme.labelLarge,
                      ),
                      child: const Text('Rendben'),
                      onPressed: () {
                        Navigator.pop(con, false);
                      }),
                )
              ],
            )
          ])));
}

Future<bool> biztos(BuildContext context, String message) async {
  if(!context.mounted) return false; 
  var result = await showDialog<bool>(
      context: context,
      builder: (con) => Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
            AlertDialog(
              title: const Center(child: Text('Kérdés', style: globalBigFont)),
              content: Center(
                  child: Column(
                children: getMessage(message),
              )),
              actions: <Widget>[
                Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                  TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(con).textTheme.labelLarge,
                      ),
                      child: const Text('Mégsem'),
                      onPressed: () {
                        Navigator.pop(con, false);
                      }),
                  TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(con).textTheme.labelLarge,
                      ),
                      child: const Text('Ok'),
                      onPressed: () {
                        Navigator.pop(con, true);
                      }),
                ]))
              ],
            )
          ])));
  return result ?? false;
}

Future<dynamic> popUpInput(BuildContext context, String title, List<Widget> body, Future<dynamic> Function() setResult) async {
  var result = await showDialog<dynamic>(
      context: context,
      builder: (con) => Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
            AlertDialog(
              title: Center(child: Text(title, style: globalBigFont)),
              content: Center(
                  child: Column(
                children: body,
              )),
              actions: <Widget>[
                Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                  TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(con).textTheme.labelLarge,
                      ),
                      child: const Text('Mégsem'),
                      onPressed: () {
                        Navigator.pop(con, null);
                      }),
                  TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(con).textTheme.labelLarge,
                      ),
                      child: const Text('Ok'),
                      onPressed: () async {
                        // ignore: use_build_context_synchronously
                        Navigator.pop(con, await setResult());
                      }),
                ]))
              ],
            )
          ])));
  return result;
}

Color? stringToColor(String colorName) {
  var hexColor = colorName.replaceAll("#", "");
  if (hexColor.length == 6) {
    hexColor = "FF$hexColor";
  }
  if (hexColor.length == 8) {
    return Color(int.parse("0x$hexColor"));
  }
  return null;
}

String whereHelper(String fieldNames, String? key) {
  String result = '';
  if (key != null && key.isNotEmpty) {
    result = ' WHERE ';
    var listFields = fieldNames.split(',');
    for (var item in listFields) {
      var separator = result == ' WHERE ' ? '' : ' OR ';
      result = '$result$separator$item LIKE "%$key%" ';
    }
  }
  return result;
}

String selectHelper(String tableName, String? idFieldName, String fieldNames) {
  return idFieldName != null
      ? 'SELECT $idFieldName,$fieldNames FROM $tableName'
      : 'SELECT $fieldNames FROM $tableName';
}

String limitHelper(int pageSize) {
  return pageSize != 0 ? ' LIMIT $pageSize' : '';
}

String displayHelper(String fieldNames, dynamic obj) {
  String result = '';
  var listFields = fieldNames.split(',');
  for (var item in listFields) {
    var separator = result == '' ? '' : ', ';
    result = result + separator + obj[item].toString();
  }
  return result;
}

T? cast<T>(x) => x is T ? x : null;

String getInnerText(String start, String end, String workString) {
  var startPos = workString.indexOf(start);
  var endPos = workString.indexOf(end);
  if ((startPos >= 0) && (endPos >= 0)) {
    return workString.substring(startPos + 1, endPos);
  }
  return '';
}

T? enumFromString<T>(Iterable<T> values, String value) {
  return values.firstWhere((type) => type.toString().split(".").last == value);
}

Map<String, dynamic> makeEntry(
    Map<String, dynamic> data, String key, dynamic value) {
  var dataEntries = <String, dynamic>{key: value};
  data.addEntries(dataEntries.entries);
  return data[key];
}

Map<String, dynamic> mergeItems(
    Map<String, dynamic> from, Map<String, dynamic> to) {
  to.map((k, v) => from[k] ?? makeEntry(from, k, v));
  return from;
}

bool isScreenWide(BuildContext context) {
  return MediaQuery.of(context).orientation == Orientation.landscape;
}

bool isMobile(BuildContext context) {
  return MediaQuery.of(context).size.shortestSide < 600;
}

String deCodePassword(String password, String secret) {
    List<int> bytes = password
        .replaceAll('[', '')
        .replaceAll(']', '')
        .split(',')
        .map<int>((e) {
      return int.tryParse(e) ?? 0;
    }).toList();
    //List<int> bytes = utf8.encode(password);
    List<int> secretBytes = utf8.encode(secret);
    List<int> coded = [];

    for (var i = 0; i < bytes.length; i++) {
      coded.add(bytes[i] - secretBytes[i]);
    }
    var a = utf8.decode(coded, allowMalformed: true);

    return a;
  }

  String codePassword(String password,  String secret) {
    List<int> bytes = utf8.encode(password);
    List<int> secretBytes = utf8.encode(secret);
    List<int> coded = [];

    for (var i = 0; i < bytes.length; i++) {
      coded.add(bytes[i] + secretBytes[i]);
    }
    var a = coded.toString();
    return a;
  }

  String passwordToHash(String password)
  {
      var bytes1 = utf8.encode(password);         // data being hashed
      var digest1 = sha256.convert(bytes1);         // Hashing Process
      return digest1.toString();
  }      
  