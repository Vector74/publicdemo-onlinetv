import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constanses/global_constanses.dart';


class CtrlScaffold extends StatefulWidget {
  final Widget body;
  final bool hasMenu;
  final String title;
  final bool hasBack;
  final AppBar? appBar;
  final String imageName;
  final double? opacity;

  const CtrlScaffold(
      {super.key,
      required this.body,
      this.hasMenu = true,
      this.title = '',
      this.hasBack = false,
      this.appBar,
      this.imageName = '',
      this.opacity});

  @override
  State<CtrlScaffold> createState() => _CtrlScaffoldState();
}

class _CtrlScaffoldState extends State<CtrlScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  void goToHome()
  {
    Navigator.pushNamed(context, '/home');
  }

  List<Widget> buttons(BuildContext context, bool hasBack, bool hasMenu) {
    List<Widget> widgets = [];
    if (hasBack) {
      widgets.add(IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          }));
    }
    if (hasMenu) {
      widgets.add(IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          }));
    }

    return widgets;
  }

  AppBar defaultAppBar(
      BuildContext context, String title, bool hasBack, bool hasMenu) {

    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: Text(title),
      actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Kilépés',
            onPressed: () async {
              final SharedPreferences prefs = await SharedPreferences.getInstance();
              prefs.setString('password', '');
              goToHome();
            },
          )],
      leading: hasBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              })
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    bool customLogic() {
      {
        // your logic
        return false;
      }
    }

    return PopScope(
        canPop: customLogic(),
        child: Scaffold(
            key: _scaffoldKey,
            appBar: null,
            drawer:
                null,
            body: MainBackGround(
                opacity: widget.opacity,
                imageName: widget.imageName,
                child: widget.body)));
  }
}

class MainBackGround extends StatelessWidget {
  final Widget child;
  final String imageName;
  final double? opacity;

  const MainBackGround(
      {super.key,
      required this.child,
      this.imageName = globalMainBG,
      this.opacity});

  @override
  Widget build(BuildContext context) {
    var mainImage = imageName;
    if (imageName == '') {
      mainImage = globalMainBG;
    }
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha:opacity ?? globalBackGroundOpacity),
              BlendMode.dstATop),
          image: AssetImage(mainImage),
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}
