import 'package:flutter/material.dart';


import '../core/controls/show_dialog.dart';
import '../core/utils/core_util.dart';
import 'models/onlinetv_models.dart';
import 'online_tv_chanel_list.dart';

class OnlineTV extends StatefulWidget {
  const OnlineTV({super.key});

  @override
  State<OnlineTV> createState() => _OnlineTVState();
}

class _OnlineTVState extends State<OnlineTV> {
  late String _token = '';
  
  void errorDialog(String message) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ShowDialog(
        message: message,
      );
    }));
  }

  void tryLogin(String name, String password) async {
    try {
      await OTVLoginHelper().getData(name,password).then((value) async {
        setState(() {
          _token = value.newtoken;        
        });
      });
    } catch (e) {
      errorDialog( e.toString().substring(11));
    }
  }
 
  @override
  void initState() {
    super.initState();
    final user = CoreUtil.getUser();
    final password = CoreUtil.getPassword();
    tryLogin(user,password); // a teszthez kell !!!
  }


  @override
  Widget build(BuildContext context) {
    return OnlineTVChannelList(token: _token);
  }
}
