import 'package:flutter/material.dart';

import '../core/controls/ctrl_scaffold.dart';
import '../core/controls/main_card.dart';
import '../core/controls/show_dialog.dart';
import 'models/onlinetv_models.dart';
import 'online_tv_player.dart';

class OnlineTVChannelList extends StatefulWidget {
  final String token;
  const OnlineTVChannelList({super.key, required this.token});

  @override
  State<OnlineTVChannelList> createState() => _OnlineTVChannelListState();
}

class _OnlineTVChannelListState extends State<OnlineTVChannelList>
    with TickerProviderStateMixin {
  late String _token;
  late bool isLoad = true;
  late OTVGetChanelListResponse getChanelListResponse;
  late OTVGetHisResponse otvGetHisResponse;
  late String _url = '';

  @override
  void initState() {
    _token = widget.token;

    super.initState();
    loadData();
  }


  void errorDialog(String message) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ShowDialog(
        message: message,
      );
    }));
  }

  void loadData() async {
    try {
      await OTVGetChanelListHelper().getData(_token).then((value) async {
        getChanelListResponse = value;
        setState(() {
          isLoad = false;
        });
      });
    } catch (e) {
      errorDialog( e.toString().substring(11));
    }
  }

  void getHLS(String token, String channelid) async {
    try {
      await OTVGetHisHelper().getData(token, channelid).then((value) async {
        setState(() {
          _url = value.hls;
          isLoad = false;
        });
      });
    } catch (e) {
      errorDialog( e.toString().substring(11));
    }
  }

  void _toggle(int index) {
    getHLS(_token, getChanelListResponse.channels![index].id);
  }

  @override
  Widget build(BuildContext context) {
    return CtrlScaffold(
        body: isLoad
            ?
            const Center(child: Text('Adatok betöltése...'))
            : Row(
                children: <Widget>[
                  MainCard(
                    width: 200,
                    height: double.infinity,
                    color: Theme.of(context).colorScheme.primary,
                    child: getChanelListResponse.channels!.isNotEmpty
                        ? ListView.builder(
                            itemCount: getChanelListResponse.channels?.length,
                            itemBuilder: (_, int index) {
                              return ListTile(
                                  onTap: () => _toggle(index),
                                  trailing: const SizedBox.shrink(),
                                  title: Text(getChanelListResponse
                                      .channels![index].name));
                            })
                        : const Text('Üres a csatonalista!'),
                  ),
                  Expanded(
                    child: _url.isEmpty
                        ? const Text('')
                        : OnlineTVPlayer(url: _url),
                  ),
                ],
              ));
  }
}
