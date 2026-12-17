import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/floor_plan_sketch.dart';

void main() {
  test('画笔和橡皮按画下的顺序记录，撤销退掉最后一笔，重做再把它拿回来', () {
    final sketch = FloorPlanSketch();
    expect(sketch.isEmpty, isTrue);
    expect(sketch.canUndo, isFalse);
    expect(sketch.canRedo, isFalse);

    sketch.addStroke(SketchTool.pen, const [
      SketchPoint(0, 0),
      SketchPoint(40, 40),
    ]);
    sketch.addStroke(SketchTool.eraser, const [SketchPoint(10, 10)]);

    expect(sketch.elements, hasLength(2));
    expect((sketch.elements.first as SketchStroke).tool, SketchTool.pen);
    expect((sketch.elements.last as SketchStroke).tool, SketchTool.eraser);
    expect(sketch.canUndo, isTrue);

    sketch.undo();
    expect(sketch.elements, hasLength(1));
    expect((sketch.elements.single as SketchStroke).tool, SketchTool.pen);
    expect(sketch.canRedo, isTrue);

    sketch.redo();
    expect(sketch.elements, hasLength(2));
    expect((sketch.elements.last as SketchStroke).tool, SketchTool.eraser);
  });

  test('撤销之后画新的一笔，丢掉重做里的内容', () {
    final sketch = FloorPlanSketch();
    sketch.addStroke(SketchTool.pen, const [SketchPoint(0, 0)]);
    sketch.addStroke(SketchTool.pen, const [SketchPoint(5, 5)]);
    sketch.undo();
    expect(sketch.canRedo, isTrue);

    sketch.addStroke(SketchTool.eraser, const [SketchPoint(9, 9)]);

    expect(sketch.canRedo, isFalse);
    expect(sketch.elements, hasLength(2));
    expect((sketch.elements.last as SketchStroke).tool, SketchTool.eraser);
    sketch.redo();
    expect(sketch.elements, hasLength(2));
  });

  test('没有可撤销或可重做的内容时，撤销和重做什么都不做', () {
    final sketch = FloorPlanSketch();

    sketch.undo();
    sketch.redo();

    expect(sketch.isEmpty, isTrue);
    expect(sketch.canUndo, isFalse);
  });

  test('清空把内容全部去掉，还能撤销回清空前的样子；空白草图清空不产生撤销步骤', () {
    final sketch = FloorPlanSketch();
    sketch.addStroke(SketchTool.pen, const [SketchPoint(1, 1)]);
    sketch.addLabel('3.6m', position: const SketchPoint(20, 30));

    sketch.clear();

    expect(sketch.isEmpty, isTrue);
    expect(sketch.canUndo, isTrue);
    sketch.undo();
    expect(sketch.elements, hasLength(2));

    // 已经是空白时再清空什么都不做：连续清空只算一步。
    sketch.clear();
    sketch.undo();
    expect(sketch.elements, hasLength(2));

    // 再撤销两次回到最初：中间那次多余的清空没有占撤销步骤。
    sketch.undo();
    expect(sketch.elements, hasLength(1));
    sketch.undo();
    expect(sketch.isEmpty, isTrue);
    expect(sketch.canUndo, isFalse);
  });

  test('插入的尺寸文字去掉首尾空白并记在指定位置，可以撤销和重做', () {
    final sketch = FloorPlanSketch();

    sketch.addLabel('  3.6m  ', position: const SketchPoint(120, 80));

    expect(sketch.elements, hasLength(1));
    final label = sketch.elements.single as SketchLabel;
    expect(label.text, '3.6m');
    expect(label.position.x, 120);
    expect(label.position.y, 80);

    sketch.undo();
    expect(sketch.isEmpty, isTrue);
    sketch.redo();
    expect((sketch.elements.single as SketchLabel).text, '3.6m');
  });

  test('空白文字和没有点的一笔不记入草图，也不占撤销步骤', () {
    final sketch = FloorPlanSketch();

    sketch.addLabel('   ', position: const SketchPoint(1, 1));
    sketch.addStroke(SketchTool.pen, const []);

    expect(sketch.isEmpty, isTrue);
    expect(sketch.canUndo, isFalse);
  });
}
