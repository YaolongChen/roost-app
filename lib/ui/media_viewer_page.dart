import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:video_player/video_player.dart';

/// 点开详情页的一张媒体后进入的查看页：照片可缩放，视频可播放。
class MediaViewerPage extends StatelessWidget {
  const MediaViewerPage({super.key, required this.media});

  final MediaDraft media;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(media.kind.label)),
      body: media.kind == MediaKind.video
          ? _VideoViewer(media: media)
          : _ImageViewer(media: media),
    );
  }
}

class _ImageViewer extends ConsumerWidget {
  const _ImageViewer({required this.media});

  final MediaDraft media;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failed = Center(child: Text(context.t.media.photoViewFailed));
    return FutureBuilder<Uint8List>(
      future: _readBytes(ref),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return failed;
        }
        final bytes = snapshot.data;
        if (bytes == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return InteractiveViewer(
          maxScale: 4,
          child: Center(
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => failed,
            ),
          ),
        );
      },
    );
  }

  Future<Uint8List> _readBytes(WidgetRef ref) async {
    final file = await ref
        .watch(mediaFileStoreProvider)
        .resolveFile(media.relativePath);
    return file.readAsBytesSync();
  }
}

class _VideoViewer extends ConsumerStatefulWidget {
  const _VideoViewer({required this.media});

  final MediaDraft media;

  @override
  ConsumerState<_VideoViewer> createState() => _VideoViewerState();
}

class _VideoViewerState extends ConsumerState<_VideoViewer> {
  VideoPlayerController? _controller;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    VideoPlayerController? controller;
    try {
      final file = await ref
          .read(mediaFileStoreProvider)
          .resolveFile(widget.media.relativePath);
      controller = VideoPlayerController.file(file);
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _controller = controller);
    } catch (_) {
      final created = controller;
      if (created != null) {
        await created.dispose();
      }
      if (mounted) {
        setState(() => _failed = true);
      }
    }
  }

  @override
  void dispose() {
    final controller = _controller;
    _controller = null;
    if (controller != null) {
      unawaited(controller.dispose());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) {
      return Center(child: Text(context.t.media.videoPlayFailed));
    }
    final controller = _controller;
    if (controller == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: VideoPlayer(controller),
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<VideoPlayerValue>(
            valueListenable: controller,
            builder: (context, value, child) => IconButton.filled(
              tooltip: value.isPlaying
                  ? context.t.media.pause
                  : context.t.media.play,
              icon: Icon(value.isPlaying ? Icons.pause : Icons.play_arrow),
              onPressed: () {
                if (value.isPlaying) {
                  controller.pause();
                } else {
                  controller.play();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
