// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ImageViewRadius extends StatefulWidget {
  const ImageViewRadius({
    super.key,
    this.width,
    this.height,
    this.imagePath,
    required this.topRight,
    required this.bottomRight,
    required this.bottomLeft,
    required this.topLeft,
  });

  final double? width;
  final double? height;
  final String? imagePath;
  final double topRight;
  final double bottomRight;
  final double bottomLeft;
  final double topLeft;

  /// Pre-cache a single image URL in the background.
  static Future<void> precache(BuildContext context, String? url) async {
    if (url == null || url.trim().isEmpty) return;
    final clean = url.trim();
    final uri = Uri.tryParse(clean);
    if (uri == null ||
        uri.host.isEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      return;
    }
    try {
      await precacheImage(CachedNetworkImageProvider(clean), context);
    } catch (_) {}
  }

  /// Pre-cache a list of upcoming image URLs at once.
  static void precacheUrls(BuildContext context, Iterable<String?> urls) {
    for (final url in urls) {
      precache(context, url);
    }
  }

  @override
  State<ImageViewRadius> createState() => _ImageViewRadiusState();
}

class _ImageViewRadiusState extends State<ImageViewRadius> {
  static const String _fallbackAsset = 'assets/images/error_image.png';

  bool _isLocalFile(String path) {
    return path.startsWith('/') || path.startsWith('file://');
  }

  bool _isValidHttpUrl(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || uri.host.isEmpty) return false;
    final scheme = uri.scheme.toLowerCase();
    return scheme == 'http' || scheme == 'https';
  }

  @override
  Widget build(BuildContext context) {
    final rawPath = widget.imagePath?.trim();
    final borderRadius = BorderRadius.only(
      topLeft: Radius.circular(widget.topLeft),
      topRight: Radius.circular(widget.topRight),
      bottomLeft: Radius.circular(widget.bottomLeft),
      bottomRight: Radius.circular(widget.bottomRight),
    );

    Widget child;
    if (rawPath == null || rawPath.isEmpty) {
      child = _errorWidget();
    } else if (_isLocalFile(rawPath)) {
      final filePath = rawPath.startsWith('file://')
          ? Uri.parse(rawPath).toFilePath()
          : rawPath;
      final file = File(filePath);
      if (file.existsSync()) {
        child = Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: FileImage(file),
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
        );
      } else {
        child = _errorWidget();
      }
    } else if (_isValidHttpUrl(rawPath)) {
      child = CachedNetworkImage(
        imageUrl: rawPath,
        width: widget.width,
        height: widget.height,
        fit: BoxFit.cover,
        alignment: Alignment.center,
        imageBuilder: (context, imageProvider) {
          return Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: imageProvider,
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          );
        },
        fadeInDuration: Duration.zero,
        fadeOutDuration: Duration.zero,
        placeholder: (context, url) => _shimmerLoader(),
        errorWidget: (context, url, error) => _errorWidget(),
      );
    } else {
      child = _errorWidget();
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ClipRRect(
        borderRadius: borderRadius,
        child: child,
      ),
    );
  }

  Widget _shimmerLoader() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: widget.width,
        height: widget.height,
        color: Colors.white,
      ),
    );
  }

  Widget _errorWidget() {
    return Container(
      width: widget.width,
      height: widget.height,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Image.asset(
        _fallbackAsset,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.person,
          color: Colors.grey.shade500,
          size: 48,
        ),
      ),
    );
  }
}
