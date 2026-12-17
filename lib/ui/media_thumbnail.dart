import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 一张媒体的小预览：照片和草图显示原图，视频显示首帧缩略图。
///
/// 先把文件读成字节再解码，不长期占着文件，删除媒体时不会因为预览而删不掉
/// （Windows 上内存映射会锁住文件）。文件读不出来或没有缩略图时显示占位图标。
class MediaThumbnail extends ConsumerStatefulWidget {
  const MediaThumbnail({
    super.key,
    required this.media,
    this.fit = BoxFit.cover,
    this.semanticLabel,
  });

  final MediaDraft media;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  ConsumerState<MediaThumbnail> createState() => _MediaThumbnailState();
}

class _MediaThumbnailState extends ConsumerState<MediaThumbnail> {
  Future<Uint8List>? _bytesFuture;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant MediaThumbnail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_pathOf(oldWidget.media) != _pathOf(widget.media)) {
      _resolve();
    }
  }

  String? _pathOf(MediaDraft media) {
    return switch (media.kind) {
      MediaKind.video => media.thumbnailRelativePath,
      MediaKind.photo || MediaKind.floorPlan => media.relativePath,
    };
  }

  void _resolve() {
    final path = _pathOf(widget.media);
    _bytesFuture = path == null ? null : _readBytes(path);
  }

  Future<Uint8List> _readBytes(String relativePath) async {
    final file = await ref
        .read(mediaFileStoreProvider)
        .resolveFile(relativePath);
    // 同步读完文件，句柄立刻关掉；不用异步读，避免预览还在读时文件被删掉而锁住。
    return file.readAsBytesSync();
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = _MediaPlaceholder(
      kind: widget.media.kind,
      semanticLabel: widget.semanticLabel,
    );
    final bytesFuture = _bytesFuture;
    if (bytesFuture == null) {
      return placeholder;
    }
    return FutureBuilder<Uint8List>(
      future: bytesFuture,
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes == null || snapshot.hasError) {
          return placeholder;
        }
        return Image.memory(
          bytes,
          fit: widget.fit,
          semanticLabel: widget.semanticLabel,
          errorBuilder: (context, error, stackTrace) => placeholder,
        );
      },
    );
  }
}

class _MediaPlaceholder extends StatelessWidget {
  const _MediaPlaceholder({required this.kind, this.semanticLabel});

  final MediaKind kind;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final icon = switch (kind) {
      MediaKind.photo => Icons.image_outlined,
      MediaKind.video => Icons.videocam_outlined,
      MediaKind.floorPlan => Icons.description_outlined,
    };
    final content = ColoredBox(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(icon, color: theme.colorScheme.onSurfaceVariant),
      ),
    );
    final label = semanticLabel;
    if (label == null) {
      return content;
    }
    return Semantics(label: label, image: true, child: content);
  }
}

/// 照片是封面时显示在缩略图角上的小标记。
class MediaCoverBadge extends StatelessWidget {
  const MediaCoverBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          context.t.media.cover,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
