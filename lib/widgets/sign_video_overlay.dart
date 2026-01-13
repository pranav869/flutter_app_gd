import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../services/sign_language_service.dart';

class SignVideoOverlay extends StatefulWidget {
  final SignLanguageService signService;

  SignVideoOverlay({required this.signService});

  @override
  _SignVideoOverlayState createState() => _SignVideoOverlayState();
}

class _SignVideoOverlayState extends State<SignVideoOverlay> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    super.initState();
    widget.signService.addListener(_onSignServiceUpdate);
  }

  void _onSignServiceUpdate() {
    final videoPath = widget.signService.currentVideo;
    
    if (videoPath != null) {
      _controller?.dispose();
      
      _controller = VideoPlayerController.asset(videoPath)
        ..initialize().then((_) {
          if (mounted) {
            setState(() {});
            _controller!.play();
            print("Video player initialized and playing: $videoPath");
          }
        }).catchError((error) {
          print("Error initializing video: $error");
          widget.signService.onVideoComplete();
        });

      _controller!.addListener(() {
        if (_controller!.value.position >= _controller!.value.duration) {
          print("Video finished playing");
          widget.signService.onVideoComplete();
        }
      });
    } else {
      _controller?.dispose();
      _controller = null;
      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    widget.signService.removeListener(_onSignServiceUpdate);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return SizedBox.shrink();
    }

    return Positioned(
      bottom: 100,
      right: 20,
      child: Container(
        width: 220,
        height: 220,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Center(
                child: AspectRatio(
                  aspectRatio: _controller!.value.aspectRatio,
                  child: VideoPlayer(_controller!),
                ),
              ),
              Positioned(
                top: 5,
                left: 5,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Sign Language',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              if (widget.signService.queueLength > 0)
                Positioned(
                  bottom: 5,
                  right: 5,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '+${widget.signService.queueLength} more',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
