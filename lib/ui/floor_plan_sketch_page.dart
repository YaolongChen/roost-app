import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/domain/floor_plan_sketch.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/floor_plan_renderer.dart';

/// 手绘户型草图的白板页。
///
/// 画笔、橡皮、撤销、重做、清空和插入尺寸文字都在这里。点「保存」把画好的内容
/// 渲染成 PNG 写进沙盒，把这条草图交回表单；没保存就返回时什么都不留。
/// 白板只画新草图，不在已有图片上标注。
class FloorPlanSketchPage extends ConsumerStatefulWidget {
  const FloorPlanSketchPage({super.key});

  @override
  ConsumerState<FloorPlanSketchPage> createState() =>
      _FloorPlanSketchPageState();
}

class _FloorPlanSketchPageState extends ConsumerState<FloorPlanSketchPage> {
  final FloorPlanSketch _sketch = FloorPlanSketch();

  SketchTool _tool = SketchTool.pen;

  /// 手指还按着时正在画的一笔。
  final List<SketchPoint> _pendingPoints = [];

  /// 已经填好、等着点一下画布放置的尺寸文字。
  String? _pendingText;

  bool _saving = false;

  bool get _canSave => !_saving && _sketch.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.t.floorPlan.title),
        actions: [
          TextButton(
            onPressed: _canSave ? _save : null,
            child: Text(
              _saving ? context.t.floorPlan.saving : context.t.floorPlan.save,
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildToolbar(context),
          if (_pendingText != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                context.t.floorPlan.placeHint,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          Expanded(child: _buildCanvas(context)),
        ],
      ),
    );
  }

  Widget _buildToolbar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SegmentedButton<SketchTool>(
            segments: [
              ButtonSegment(
                value: SketchTool.pen,
                icon: const Icon(Icons.edit_outlined),
                label: Text(context.t.floorPlan.pen),
              ),
              ButtonSegment(
                value: SketchTool.eraser,
                icon: const Icon(Icons.auto_fix_normal_outlined),
                label: Text(context.t.floorPlan.eraser),
              ),
            ],
            selected: {_tool},
            onSelectionChanged: _saving
                ? null
                : (selection) => setState(() => _tool = selection.first),
          ),
          IconButton(
            tooltip: context.t.floorPlan.undo,
            onPressed: _sketch.canUndo && !_saving ? _undo : null,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: context.t.floorPlan.redo,
            onPressed: _sketch.canRedo && !_saving ? _redo : null,
            icon: const Icon(Icons.redo),
          ),
          IconButton(
            tooltip: context.t.common.clear,
            onPressed: _sketch.isNotEmpty && !_saving ? _clear : null,
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
          TextButton.icon(
            onPressed: _saving ? null : _askForText,
            icon: const Icon(Icons.straighten),
            label: Text(context.t.floorPlan.insertText),
          ),
        ],
      ),
    );
  }

  Widget _buildCanvas(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = math.min(
          constraints.maxWidth / floorPlanSketchWidth,
          constraints.maxHeight / floorPlanSketchHeight,
        );
        final size = Size(
          floorPlanSketchWidth * scale,
          floorPlanSketchHeight * scale,
        );
        // 等待放置文字时画布只响应点按；平时只响应拖动。
        final placingText = _pendingText != null;
        return Center(
          child: Semantics(
            container: true,
            label: context.t.floorPlan.canvasLabel,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: placingText
                  ? (details) => _placeText(details.localPosition, scale)
                  : null,
              onPanStart: placingText
                  ? null
                  : (details) => _startStroke(details.localPosition, scale),
              onPanUpdate: placingText
                  ? null
                  : (details) => _extendStroke(details.localPosition, scale),
              onPanEnd: placingText ? null : (_) => _endStroke(),
              child: CustomPaint(
                size: size,
                painter: _SketchPainter(
                  elements: _sketch.elements,
                  pendingStroke: _pendingStroke,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  SketchStroke? get _pendingStroke {
    if (_pendingPoints.isEmpty) {
      return null;
    }
    return SketchStroke(tool: _tool, points: List.of(_pendingPoints));
  }

  /// 屏幕上的一点换算成草图坐标，并收在画布范围内。
  SketchPoint _toSketchPoint(Offset local, double scale) {
    return SketchPoint(
      (local.dx / scale).clamp(0.0, floorPlanSketchWidth),
      (local.dy / scale).clamp(0.0, floorPlanSketchHeight),
    );
  }

  void _startStroke(Offset local, double scale) {
    setState(() {
      _pendingPoints
        ..clear()
        ..add(_toSketchPoint(local, scale));
    });
  }

  void _extendStroke(Offset local, double scale) {
    setState(() => _pendingPoints.add(_toSketchPoint(local, scale)));
  }

  void _endStroke() {
    final points = List<SketchPoint>.of(_pendingPoints);
    setState(() {
      _pendingPoints.clear();
      _sketch.addStroke(_tool, points);
    });
  }

  void _undo() {
    setState(_sketch.undo);
  }

  void _redo() {
    setState(_sketch.redo);
  }

  void _clear() {
    setState(_sketch.clear);
  }

  Future<void> _askForText() async {
    final text = await showDialog<String>(
      context: context,
      builder: (_) => const _TextPromptDialog(),
    );
    if (text == null || !mounted) {
      return;
    }
    setState(() => _pendingText = text.trim());
  }

  void _placeText(Offset local, double scale) {
    final text = _pendingText;
    if (text == null) {
      return;
    }
    final point = _toSketchPoint(local, scale);
    setState(() {
      _sketch.addLabel(text, x: point.x, y: point.y);
      _pendingText = null;
    });
  }

  /// 把画好的草图存成 PNG 写进沙盒，并把这条草图交回表单。
  Future<void> _save() async {
    if (!_canSave) {
      return;
    }
    setState(() => _saving = true);
    final store = ref.read(mediaFileStoreProvider);
    try {
      final relativePath = await store.writeBytes(
        await renderFloorPlanPng(_sketch),
        extension: '.png',
      );
      if (!mounted) {
        // 表单已经不在了：这张图没有主人，删掉。
        await store.deleteFiles([relativePath]);
        return;
      }
      Navigator.of(
        context,
      ).pop(MediaDraft(kind: MediaKind.floorPlan, relativePath: relativePath));
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.t.floorPlan.saveFailed)));
      }
    }
  }
}

/// 输入尺寸文字的弹窗；确认时文字不能是空白。
class _TextPromptDialog extends StatefulWidget {
  const _TextPromptDialog();

  @override
  State<_TextPromptDialog> createState() => _TextPromptDialogState();
}

class _TextPromptDialogState extends State<_TextPromptDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.t.floorPlan.insertText),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          decoration: InputDecoration(
            labelText: context.t.floorPlan.textLabel,
            hintText: context.t.floorPlan.textHint,
          ),
          validator: (value) => (value ?? '').trim().isEmpty
              ? context.t.floorPlan.textRequired
              : null,
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.floorPlan.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(context.t.floorPlan.confirm),
        ),
      ],
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    Navigator.of(context).pop(_controller.text);
  }
}

/// 白板画布：已画的内容加上手指还按着的那一笔。
class _SketchPainter extends CustomPainter {
  _SketchPainter({required this.elements, required this.pendingStroke});

  final List<SketchElement> elements;
  final SketchStroke? pendingStroke;

  @override
  void paint(Canvas canvas, Size size) {
    paintFloorPlanSketch(
      canvas,
      FloorPlanSketch(elements),
      size: size,
      pendingStroke: pendingStroke,
    );
  }

  @override
  bool shouldRepaint(_SketchPainter oldDelegate) {
    return oldDelegate.elements != elements ||
        oldDelegate.pendingStroke != pendingStroke;
  }
}
