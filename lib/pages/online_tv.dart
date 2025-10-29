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
  bool _isLoading = true;
  
  void errorDialog(String message) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ShowDialog(
        message: message,
      );
    }));
  }

  void tryLogin(String name, String password) async {
    try {
      final value = await OTVLoginHelper().getData(name, password);
      if (mounted) {
        setState(() {
          _token = value.newtoken;
        });
      }
    } catch (e) {
      if (mounted) {
        errorDialog(e.toString().substring(11));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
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
    return _isLoading
        ? const Center(child: CircularProgressIndicator())
        : OnlineTVChannelList(token: _token);
  }
}
