import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:roost/domain/floor_plan_sketch.dart';

/// 草图的逻辑宽高。
///
/// 白板上的点都按这个尺寸记录，屏幕上按可用空间等比缩放，存成 PNG 时再乘像素比。
const double floorPlanSketchWidth = 800;

const double floorPlanSketchHeight = 600;

/// 存成 PNG 时的像素比：一张草图导出为 1600×1200。
const double floorPlanPngPixelRatio = 2;

const Color _paper = Color(0xFFFFFFFF);
const Color _ink = Color(0xFF212121);
const double _penWidth = 3;
const double _eraserWidth = 18;
const double _labelFontSize = 20;

/// 把草图画到 [canvas] 上，按 [size] 等比铺满。
///
/// 白板页用它画屏幕上的画布，保存时用它画要存成 PNG 的那张图，两处画法一致。
/// [pendingStroke] 是还没落定的一笔（手指还按着），只画在屏幕上，不进草图。
void paintFloorPlanSketch(
  ui.Canvas canvas,
  FloorPlanSketch sketch, {
  required ui.Size size,
  SketchStroke? pendingStroke,
}) {
  canvas.drawRect(Offset.zero & size, ui.Paint()..color = _paper);
  canvas.save();
  canvas.scale(
    size.width / floorPlanSketchWidth,
    size.height / floorPlanSketchHeight,
  );
  for (final element in sketch.elements) {
    switch (element) {
      case SketchStroke():
        _paintStroke(canvas, element);
      case SketchLabel():
        _paintLabel(canvas, element);
    }
  }
  if (pendingStroke != null) {
    _paintStroke(canvas, pendingStroke);
  }
  canvas.restore();
}

/// 把草图渲染成 PNG 字节。
Future<Uint8List> renderFloorPlanPng(FloorPlanSketch sketch) async {
  final width = (floorPlanSketchWidth * floorPlanPngPixelRatio).round();
  final height = (floorPlanSketchHeight * floorPlanPngPixelRatio).round();
  final recorder = ui.PictureRecorder();
  paintFloorPlanSketch(
    ui.Canvas(recorder),
    sketch,
    size: ui.Size(width.toDouble(), height.toDouble()),
  );
  final picture = recorder.endRecording();
  try {
    final image = await picture.toImage(width, height);
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) {
        throw StateError('草图导出 PNG 失败');
      }
      return data.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  } finally {
    picture.dispose();
  }
}

/// 画一笔：画笔是深色细线，橡皮用纸的颜色盖掉画过的地方。
void _paintStroke(ui.Canvas canvas, SketchStroke stroke) {
  final isPen = stroke.tool == SketchTool.pen;
  final paint = ui.Paint()
    ..style = ui.PaintingStyle.stroke
    ..strokeCap = ui.StrokeCap.round
    ..strokeJoin = ui.StrokeJoin.round
    ..strokeWidth = isPen ? _penWidth : _eraserWidth
    ..color = isPen ? _ink : _paper;

  final points = stroke.points;
  if (points.length == 1) {
    // 只点了一下：画一个圆点，否则屏幕上什么都不显示。
    canvas.drawCircle(
      Offset(points.single.x, points.single.y),
      paint.strokeWidth / 2,
      paint..style = ui.PaintingStyle.fill,
    );
    return;
  }

  final path = ui.Path()..moveTo(points.first.x, points.first.y);
  for (final point in points.skip(1)) {
    path.lineTo(point.x, point.y);
  }
  canvas.drawPath(path, paint);
}

/// 画一段尺寸文字，[SketchLabel.position] 是文字左上角。
void _paintLabel(ui.Canvas canvas, SketchLabel label) {
  final painter = TextPainter(
    text: TextSpan(
      text: label.text,
      style: const TextStyle(color: _ink, fontSize: _labelFontSize),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  painter.paint(canvas, Offset(label.position.x, label.position.y));
}
