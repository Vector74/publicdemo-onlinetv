import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/material.dart';
import 'package:onlinetv/pages/online_tv.dart';

import 'core/constanses/global_constanses.dart';
import 'core/controls/ctrl_scaffold.dart';
import 'core/utils/core_util.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CoreUtil.loadConfig(); // Konfiguráció betöltése
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    initializeDateFormatting('hu_HU', null);
    return MaterialApp(
      title: 'Main program',
      theme: globalTheme,
      debugShowCheckedModeBanner: false,
      home: const MainPage(),
      routes: {'/home': (context) => const MainPage()},
      builder: (context, widget) {
        Widget error = const Scaffold(
            body: MainBackGround(
                imageName: globalErrorHeadBG,
                child: Center(
                    child: Text(
                  '...Renderelési hiba...',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ))));
        ErrorWidget.builder = (errorDetails) => error;

        if (widget != null) return widget;
        throw StateError('widget is null');
      },
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return OnlineTV();
  }
}
