import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomImageView extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final Color? color;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool isCircular;

  const CustomImageView({
    Key? key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.color,
    this.placeholder,
    this.errorWidget,
    this.isCircular = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Handle empty path
    if (path.isEmpty) {
      return _buildPlaceholder(width, height, errorWidget);
    }

    // Handle network URLs
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return _buildNetworkImage(
        path,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        color: color,
        placeholder: placeholder,
        errorWidget: errorWidget,
        isCircular: isCircular,
      );
    }
    // Handle local assets
    else {
      return _buildAssetImage(
        path,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        color: color,
        errorWidget: errorWidget,
        isCircular: isCircular,
      );
    }
  }

  Widget _buildNetworkImage(
      String url, {
        double? width,
        double? height,
        BoxFit fit = BoxFit.contain,
        Alignment alignment = Alignment.center,
        Color? color,
        Widget? placeholder,
        Widget? errorWidget,
        bool isCircular = false,
      }) {
    if (url.toLowerCase().endsWith('.svg')) {
      return SvgPicture.network(
        url,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        color: color,
        placeholderBuilder: placeholder != null
            ? (_) => placeholder!
            : (_) => _buildPlaceholder(width, height),
      );
    } else {
      final image = CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        color: color,
        placeholder: (context, url) =>
        placeholder ?? _buildPlaceholder(width, height),
        errorWidget: (context, url, error) =>
        errorWidget ?? _buildPlaceholder(width, height, errorWidget),
      );

      return isCircular
          ? ClipOval(child: image)
          : image;
    }
  }

  Widget _buildAssetImage(
      String path, {
        double? width,
        double? height,
        BoxFit fit = BoxFit.contain,
        Alignment alignment = Alignment.center,
        Color? color,
        Widget? errorWidget,
        bool isCircular = false,
      }) {
    try {
      if (path.toLowerCase().endsWith('.svg')) {
        final image = SvgPicture.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          alignment: alignment,
          color: color,
        );
        return isCircular ? ClipOval(child: image) : image;
      } else {
        final image = Image.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          alignment: alignment,
          color: color,
        );
        return isCircular ? ClipOval(child: image) : image;
      }
    } catch (e) {
      return errorWidget ?? _buildPlaceholder(width, height, errorWidget);
    }
  }

  Widget _buildPlaceholder([double? width, double? height, Widget? widget]) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: widget ?? const Icon(Icons.image, color: Colors.grey),
    );
  }
}