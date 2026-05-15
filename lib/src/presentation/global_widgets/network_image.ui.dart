import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show BorderRadiusExtension, SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

// Global cache for image providers to prevent reloading
final _imageCache = <String, ImageProvider>{};

class NetworkImageUi extends StatefulWidget {
  const NetworkImageUi({
    required this.imageUrl,
    super.key,
    this.height = 40,
    this.width = 40,
    this.isCircle = true,
    this.borderRadius,
    this.shimmerColor,
    this.baseWidget,
    this.imageBorder,
    this.padding,
    this.child,
    this.backgroundColor,
    this.builder,
  });

  final String? imageUrl;
  final Border? imageBorder;
  final double height;
  final double width;
  final bool isCircle;
  final BorderRadiusGeometry? borderRadius;
  final Color? shimmerColor;
  final Widget? baseWidget;
  final Widget? child;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Widget Function(ImageProvider<Object>)? builder;

  @override
  State<NetworkImageUi> createState() => _NetworkImageUiState();
}

class _NetworkImageUiState extends State<NetworkImageUi> with AutomaticKeepAliveClientMixin {
  // Store the image provider to avoid recreating it on rebuilds
  ImageProvider? _cachedImageProvider;
  String? _lastImageUrl;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  bool get wantKeepAlive => true; // Keep this widget alive when it would otherwise be disposed

  @override
  void initState() {
    super.initState();
    // Check if we already have this image in the global cache
    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      final cachedProvider = _imageCache[widget.imageUrl];
      if (cachedProvider != null) {
        _cachedImageProvider = cachedProvider;
        _lastImageUrl = widget.imageUrl;
        _isLoading = false;
      }
    }
  }

  @override
  void didUpdateWidget(NetworkImageUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only reset the image provider if the URL has changed
    if (oldWidget.imageUrl != widget.imageUrl) {
      // Check if we already have this image in the global cache
      if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
        final cachedProvider = _imageCache[widget.imageUrl];
        if (cachedProvider != null) {
          _cachedImageProvider = cachedProvider;
          _lastImageUrl = widget.imageUrl;
          _isLoading = false;
          return;
        }
      }

      _lastImageUrl = widget.imageUrl;
      _isLoading = true;
      _hasError = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin

    if (widget.imageUrl?.isEmpty ?? true) {
      return widget.baseWidget ??
          SkeletonContainer(
            height: widget.height.r,
            width: widget.width.r,
            isCircle: widget.isCircle,
            color: widget.shimmerColor,
          );
    }

    // If we already have a cached image provider and the URL hasn't changed,
    // just return the container with the cached image
    if (_cachedImageProvider != null && _lastImageUrl == widget.imageUrl && !_isLoading && !_hasError) {
      return widget.builder?.call(_cachedImageProvider!) ??
          Container(
            height: widget.height.r,
            width: widget.width.r,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: _cachedImageProvider!,
                fit: BoxFit.cover,
              ),
              border: widget.imageBorder,
              color: widget.backgroundColor,
              shape: widget.isCircle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: widget.isCircle ? null : widget.borderRadius ?? AppRadius.radiusS.r,
            ),
            child: widget.child,
          );
    }

    return KeyedSubtree(
      key: ValueKey('network_image_${widget.imageUrl}'),
      child: CachedNetworkImage(
        key: ValueKey('cached_network_image_${widget.imageUrl}'),
        imageUrl: widget.imageUrl ?? '',
        height: widget.height.r,
        width: widget.width.r,
        fit: BoxFit.cover,
        memCacheHeight: (widget.height * 10).toInt(),
        memCacheWidth: (widget.width * 10).toInt(),
        useOldImageOnUrlChange: true,
        fadeInDuration: Duration.zero,
        fadeOutDuration: Duration.zero,
        placeholderFadeInDuration: Duration.zero,
        errorWidget: (_, _, _) {
          return widget.baseWidget ??
              SkeletonContainer(
                height: widget.height.r,
                width: widget.width.r,
                isCircle: widget.isCircle,
                color: widget.shimmerColor,
              );
        },
        placeholder: (context, url) {
          // If we already have a cached image provider and the URL hasn't changed,
          // just return the container with the cached image
          if (_cachedImageProvider != null && _lastImageUrl == widget.imageUrl && !_isLoading && !_hasError) {
            return widget.builder?.call(_cachedImageProvider!) ??
                Container(
                  height: widget.height.r,
                  width: widget.width.r,
                  padding: widget.padding,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: _cachedImageProvider!,
                      fit: BoxFit.cover,
                    ),
                    color: widget.backgroundColor,
                    border: widget.imageBorder,
                    shape: widget.isCircle ? BoxShape.circle : BoxShape.rectangle,
                    borderRadius: widget.isCircle ? null : widget.borderRadius ?? AppRadius.radiusS.r,
                  ),
                  child: widget.child,
                );
          }

          return widget.baseWidget ??
              SkeletonContainer(
                height: widget.height.r,
                width: widget.width.r,
                isCircle: widget.isCircle,
                color: widget.shimmerColor,
              );
        },
        imageBuilder: (_, imageProvider) {
          _isLoading = false;
          _cachedImageProvider = imageProvider;
          _lastImageUrl = widget.imageUrl;

          // Store in global cache
          if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
            _imageCache[widget.imageUrl!] = imageProvider;
          }

          return widget.builder?.call(_cachedImageProvider!) ??
              Container(
                height: widget.height.r,
                width: widget.width.r,
                padding: widget.padding,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                  color: widget.backgroundColor,
                  border: widget.imageBorder,
                  shape: widget.isCircle ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: widget.isCircle ? null : widget.borderRadius ?? AppRadius.radiusS.r,
                ),
                child: widget.child,
              );
        },
      ),
    );
  }
}
