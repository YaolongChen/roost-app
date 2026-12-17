/// 白板上的工具：画笔画线，橡皮把画过的地方擦掉。
enum SketchTool { pen, eraser }

/// 草图坐标系里的一个点。
///
/// 草图有自己的逻辑尺寸（见 `lib/ui/floor_plan_renderer.dart`），与屏幕像素无关，
/// 所以这里不用 `Offset`：领域层不依赖 Flutter。
class SketchPoint {
  const SketchPoint(this.x, this.y);

  final double x;
  final double y;
}

/// 白板上的一项内容：一笔，或一段尺寸文字。
sealed class SketchElement {
  const SketchElement();
}

/// 白板上的一笔：画笔或橡皮经过的点，按画下的顺序排列。
class SketchStroke extends SketchElement {
  SketchStroke({required this.tool, required List<SketchPoint> points})
    : points = List.unmodifiable(points);

  final SketchTool tool;
  final List<SketchPoint> points;
}

/// 白板上的一段尺寸文字，位置是文字左上角。
class SketchLabel extends SketchElement {
  const SketchLabel({required this.text, required this.x, required this.y});

  final String text;
  final double x;
  final double y;
}

/// 白板上正在画的一张户型草图。
///
/// 内容按画下的顺序记录，橡皮也是其中一笔（擦在画笔之后的那一笔上）。
/// 撤销、重做和清空都按整份内容快照来回退：先画的东西后擦掉，撤销一次就回到擦之前。
class FloorPlanSketch {
  FloorPlanSketch([Iterable<SketchElement> initial = const []])
    : _elements = List.of(initial);

  List<SketchElement> _elements;
  final List<List<SketchElement>> _undo = [];
  final List<List<SketchElement>> _redo = [];

  /// 当前的全部内容，按画下的顺序。
  List<SketchElement> get elements => List.unmodifiable(_elements);

  bool get isEmpty => _elements.isEmpty;

  bool get isNotEmpty => _elements.isNotEmpty;

  bool get canUndo => _undo.isNotEmpty;

  bool get canRedo => _redo.isNotEmpty;

  /// 记下一笔；没有点的一笔不算数，也不占撤销步骤。
  void addStroke(SketchTool tool, List<SketchPoint> points) {
    if (points.isEmpty) {
      return;
    }
    _apply([..._elements, SketchStroke(tool: tool, points: points)]);
  }

  /// 在指定位置插入一段尺寸文字；空白文字不算数，也不占撤销步骤。
  void addLabel(String text, {required double x, required double y}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return;
    }
    _apply([..._elements, SketchLabel(text: trimmed, x: x, y: y)]);
  }

  /// 退掉最近一步；没有可退的内容时什么都不做。
  void undo() {
    if (_undo.isEmpty) {
      return;
    }
    _redo.add(_elements);
    _elements = _undo.removeLast();
  }

  /// 拿回刚退掉的一步；没有可拿回的内容时什么都不做。
  void redo() {
    if (_redo.isEmpty) {
      return;
    }
    _undo.add(_elements);
    _elements = _redo.removeLast();
  }

  /// 清空白板；本来就是空白时不占撤销步骤。
  void clear() {
    if (_elements.isEmpty) {
      return;
    }
    _apply([]);
  }

  /// 记下新内容：旧内容进撤销栈，重做栈清空。
  void _apply(List<SketchElement> next) {
    _undo.add(_elements);
    _redo.clear();
    _elements = next;
  }
}
