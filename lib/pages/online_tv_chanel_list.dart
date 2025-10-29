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
  late Future<OTVGetChanelListResponse> _loadChannelsFuture;
  late OTVGetHisResponse otvGetHisResponse;
  late String _url = '';

  @override
  void initState() {
    super.initState();
    _token = widget.token;
    _loadChannelsFuture = loadData();
  }


  void errorDialog(String message) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ShowDialog(
        message: message,
      );
    }));
  }

  Future<OTVGetChanelListResponse> loadData() async {
    return OTVGetChanelListHelper().getData(_token);
  }

  void getHLS(String token, String channelid) async {
    try {
      await OTVGetHisHelper().getData(token, channelid).then((value) async {
        setState(() {
          _url = value.hls;
        });
      });
    } catch (e) {
      errorDialog( e.toString().substring(11));
    }
  }

  void _toggle(OTVGetChanelListResponse response, int index) {
    getHLS(_token, response.channels![index].id);
  }

  @override
  Widget build(BuildContext context) {
    return CtrlScaffold(
      body: FutureBuilder<OTVGetChanelListResponse>(
        future: _loadChannelsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: Text('Adatok betöltése...'));
          } else if (snapshot.hasError) {
            // A hibaüzenetet közvetlenül itt is meg lehetne jeleníteni,
            // ahelyett, hogy egy új oldalra navigálnánk.
            // Például: return Center(child: Text('Hiba: ${snapshot.error}'));
            // A jelenlegi errorDialog megvalósításod miatt itt egy üres
            // Containert adok vissza, miután a dialógus elindult.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                errorDialog(snapshot.error.toString().substring(11));
              }
            });
            return const SizedBox.shrink();
          } else if (snapshot.hasData) {
            final getChanelListResponse = snapshot.data!;
            return Row(
              children: <Widget>[
                MainCard(
                  width: 200,
                  height: double.infinity,
                  color: Theme.of(context).colorScheme.primary,
                  child: getChanelListResponse.channels != null &&
                          getChanelListResponse.channels!.isNotEmpty
                      ? ListView.builder(
                          itemCount: getChanelListResponse.channels?.length,
                          itemBuilder: (_, int index) {
                            return ListTile(
                                onTap: () => _toggle(getChanelListResponse, index),
                                trailing: const SizedBox.shrink(),
                                title: Text(getChanelListResponse.channels![index].name));
                          })
                      : const Text('Üres a csatornalista!'),
                ),
                Expanded(
                  child: _url.isEmpty ? const Center(child: Text('Válassz egy csatornát!')) : OnlineTVPlayer(url: _url),
                ),
              ],
            );
          }
          return const Center(child: Text('Ismeretlen állapot'));
        },
      ),
    );
  }
}
