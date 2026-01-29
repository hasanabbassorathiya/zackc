import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'dart:ui' as ui;

import 'package:path_provider/path_provider.dart';

class ScreenshotController {
  late GlobalKey _containerKey;
  ScreenshotController() {
    _containerKey = GlobalKey();
  }

  Future<File> capture({
    String path = "",
    double pixelRatio = 1,
    Duration delay = const Duration(milliseconds: 20)
  }) {
    //DElay is required. See Issue https://github.com/flutter/flutter/issues/22308
    return Future.delayed(delay, () async {
      try {
        final context = _containerKey.currentContext;
        if (context == null) throw Exception('Screenshot context not available');
        RenderRepaintBoundary boundary =
        context.findRenderObject() as RenderRepaintBoundary;
        ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
        ByteData? byteData =
        await image.toByteData(format: ui.ImageByteFormat.png);
        if (byteData == null) throw Exception('Failed to encode image');
        Uint8List pngBytes = byteData.buffer.asUint8List();
        if (path == "") {
          final directory = (await getApplicationDocumentsDirectory()).path;
          String fileName = DateTime.now().toIso8601String();
          path = '$directory/$fileName.png';
        }
        File imgFile = File(path);
        await imgFile.writeAsBytes(pngBytes).then((onValue) {});
        return imgFile;
      } on Exception {
        throw (Exception);
      }
    });
  }


  Future<ui.Image> captureAsUiImage({
    double pixelRatio = 1,
    Duration delay = const Duration(milliseconds: 20)
  }) {
    //Delay is required. See Issue https://github.com/flutter/flutter/issues/22308
    return Future.delayed(delay, () async {
      try {
        final context = _containerKey.currentContext;
        if (context == null) throw Exception('Screenshot context not available');
        RenderRepaintBoundary boundary =
        context.findRenderObject() as RenderRepaintBoundary;
        return await boundary.toImage(pixelRatio: pixelRatio);
      } on Exception {
        throw (Exception);
      }
    });
  }

}


class Screenshot<T> extends StatefulWidget {
  final Widget? child;
  final ScreenshotController? controller;
  final GlobalKey? containerKey;
  const Screenshot({super.key, this.child, this.controller, this.containerKey});
  @override
  State<Screenshot> createState() {
    return ScreenshotState();
  }
}

class ScreenshotState extends State<Screenshot> with TickerProviderStateMixin {
  late ScreenshotController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? ScreenshotController();
  }

  @override
  void didUpdateWidget(Screenshot oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.controller != oldWidget.controller) {
      final newController = widget.controller;
      final oldController = oldWidget.controller;
      if (newController != null && oldController != null) {
        newController._containerKey = oldController._containerKey;
      }
      if (oldController != null && newController == null) {
        _controller._containerKey = oldController._containerKey;
      }
      if (newController != null) {
        _controller = newController;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: _controller._containerKey,
      child: widget.child ?? const SizedBox.shrink(),
    );
  }
}