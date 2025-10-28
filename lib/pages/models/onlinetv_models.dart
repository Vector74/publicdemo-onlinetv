import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:onlinetv/core/utils/core_util.dart';


class OTVLoginRequest {
  final String cmd = 'userLogin';
  final String identifier;
  final String password;

  const OTVLoginRequest({required this.identifier, required this.password});

  Map<String, dynamic> toJson() =>
      {'do': cmd, 'identifier': identifier, 'password': password};
}

class OTVLoginResponse {
  final int success;
  final String errormsg;
  final int loginok;
  final String newtoken;

  const OTVLoginResponse(
      {required this.success,
      required this.errormsg,
      required this.loginok,
      required this.newtoken});

  factory OTVLoginResponse.fromJson(Map<String, dynamic> json) =>
      OTVLoginResponse(
          success: json['succes'],
          errormsg: json['errormsg'],
          loginok: json['loginok'],
          newtoken: json['newtoken'] ?? '');

  Map<String, dynamic> toJson() =>
      {'succes': success, 'errormsg': errormsg, 'newtoken': newtoken};
}

class OTVLoginHelper {
  final String url = CoreUtil.getUrl();
  Future<OTVLoginResponse> getData(String identifier, String password) async {
    final httpResponse = await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        encoding: Encoding.getByName('utf-8'),
        body: {
          'do': 'userLogin',
          'identifier': identifier,
          'password': password
        });

    if (httpResponse.statusCode == 200) {
      OTVLoginResponse response = OTVLoginResponse.fromJson(
          jsonDecode(httpResponse.body) as Map<String, dynamic>);
      if (response.newtoken.isNotEmpty) {
        return response;
      } else {
        throw Exception(response.errormsg);
      }
    } else {
      throw Exception('Failed to query server.');
    }
  }
}



class OTVGetChanelListRequest {
  final String cmd = 'getChannelsList';
  final String token;
  final String client = 'android';

  const OTVGetChanelListRequest({required this.token});

  Map<String, dynamic> toJson() =>
      {'do': cmd, 'token': token, 'client': client};
}

class OTVChanel {
  final String img;
  final String name;
  final String theme;
  final String id;
  final int access;

  const OTVChanel(
      {required this.img,
      required this.name,
      required this.theme,
      required this.id,
      required this.access});

  factory OTVChanel.fromJson(Map<String, dynamic> json) => OTVChanel(
        img: json['img'],
        name: json['name'],
        theme: json['theme'],
        id: json['id'],
        access: json['access'],
      );

  Map<String, dynamic> toJson() =>
      {'img': img, 'name': name, 'theme': theme, 'id': id, 'access': access};
}

class OTVTheme {
  final String theme;
  final List<OTVChanel>? channels;

  const OTVTheme({required this.theme, required this.channels});

  factory OTVTheme.fromJson(Map<String, dynamic> json) => OTVTheme(
        theme: json['theme'],
        channels: json['channels'] == null
            ? null
            : (json['channels'] as List)
                .map((i) => OTVChanel.fromJson(i))
                .toList(),
      );
}

class OTVGetChanelListResponse {
  final int success;
  final String errormsg;
  final int tokenok;
  final List<OTVTheme>? themes;
  final List<OTVChanel>? channels;

  const OTVGetChanelListResponse(
      {required this.success,
      required this.errormsg,
      required this.tokenok,
      required this.themes,
      required this.channels});

  factory OTVGetChanelListResponse.fromJson(Map<String, dynamic> json) =>
      OTVGetChanelListResponse(
        success: json['succes'],
        errormsg: json['errormsg'],
        tokenok: json['tokenok'],
        themes: json['themes'] == null
            ? null
            : (json['themes'] as List)
                .map((i) => OTVTheme.fromJson(i))
                .toList(),
        channels: json['userchannels'] == null
            ? null
            : (json['userchannels'] as List)
                .map((i) => OTVChanel.fromJson(i))
                .toList(),        
      );
}

class OTVGetChanelListHelper {
    final String url = CoreUtil.getUrl();
    Future<OTVGetChanelListResponse> getData(String token) async {
    final httpResponse = await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        encoding: Encoding.getByName('utf-8'),
        body: {
          'do': 'getChannelsList',
          'token': token,
          'client': 'android'
        });

    if (httpResponse.statusCode == 200) {
      OTVGetChanelListResponse response = OTVGetChanelListResponse.fromJson(
          jsonDecode(httpResponse.body) as Map<String, dynamic>);
      if (response.errormsg.isEmpty) {
        return response;
      } else {
        throw Exception(response.errormsg);
      }
    } else {
      throw Exception('Failed to query server.');
    }
  }
}


class OTVGetHisRequest {
  final String cmd = 'getHls';
  final String token;
  final String client = 'android';
  final String channelid;
  


  const OTVGetHisRequest({required this.token, required this.channelid});

  Map<String, dynamic> toJson() =>
      {'do': cmd, 'token': token, 'client': client, 'channelid': channelid};
}

class OTVGetHisResponse {
  final int success;
  final String errormsg;
  final int tokenok;
  final String hls;

  const OTVGetHisResponse(
      {required this.success,
      required this.errormsg,
      required this.tokenok,
      required this.hls});

  factory OTVGetHisResponse.fromJson(Map<String, dynamic> json) =>
      OTVGetHisResponse(
          success: json['succes'],
          errormsg: json['errormsg'],
          tokenok: json['tokenok'],
          hls: json['hls'] ?? '');
}

class OTVGetHisHelper {
  final String url = CoreUtil.getUrl();
  Future<OTVGetHisResponse> getData(String token, String channelid) async {
    final httpResponse = await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        encoding: Encoding.getByName('utf-8'),
        body: {
          'do': 'getHls',
          'token': token,
          'client': 'android',
          'channelid': channelid,
        });

    if (httpResponse.statusCode == 200) {
      OTVGetHisResponse response = OTVGetHisResponse.fromJson(
          jsonDecode(httpResponse.body) as Map<String, dynamic>);
      if (response.errormsg.isEmpty) {
        return response;
      } else {
        throw Exception(response.errormsg);
      }
    } else {
      throw Exception('Failed to query server.');
    }
  }
}