import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class OnlineTVPlayer extends StatefulWidget {
  final String url;
  const OnlineTVPlayer({super.key, required this.url});

  @override
  State<OnlineTVPlayer> createState() => _OnlineTVPlayerState();

}

class _OnlineTVPlayerState extends State<OnlineTVPlayer> {
  late VideoPlayerController _controller;
  late String _url = '';
  
  void updateURL(String url)
  {
    if ( _url != url) {
    _url = url;
    _controller = VideoPlayerController.networkUrl(Uri.parse(
        url))
      ..initialize().then((_) {
        _controller.value.isPlaying
                  ? _controller.pause()
                  : _controller.play();
        setState(() {});
      });
    }
  }
 
  @override
  void initState() {
    super.initState();
    updateURL ( widget.url );
    
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    updateURL(widget.url);
    return Scaffold(
      backgroundColor: Colors.transparent,
        body: Center(
          child: _controller.value.isInitialized
              ? AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: 
                  
                  VideoPlayer(_controller),
                )
              : Container(),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              _controller.value.isPlaying
                  ? _controller.pause()
                  : _controller.play();
            });
          },
          child: Icon(
            _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
          ),
        ),
    );
  }

  
}