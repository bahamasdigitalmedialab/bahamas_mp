import 'dart:io';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

class MediaPreviewScreen extends StatefulWidget {
  final String mediaUrl;
  final String mediaType; // 'image', 'video'

  const MediaPreviewScreen({
    Key? key,
    required this.mediaUrl,
    required this.mediaType,
  }) : super(key: key);

  @override
  State<MediaPreviewScreen> createState() => _MediaPreviewScreenState();
}

class _MediaPreviewScreenState extends State<MediaPreviewScreen> {
  late final Player _player;
  late final VideoController _controller;

  @override
  void initState() {
    super.initState();
    if (widget.mediaType == 'video') {
      _player = Player();
      _controller = VideoController(_player);
      _player.open(Media(widget.mediaUrl));
    }
  }

  @override
  void dispose() {
    if (widget.mediaType == 'video') {
      _player.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: widget.mediaType == 'image'
                ? Image.network(widget.mediaUrl, fit: BoxFit.contain)
                : Video(controller: _controller),
          ),
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}