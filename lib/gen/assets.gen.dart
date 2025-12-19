// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/banner.png
  AssetGenImage get banner => const AssetGenImage('assets/images/banner.png');

  /// File path: assets/images/banner2.png
  AssetGenImage get banner2 => const AssetGenImage('assets/images/banner2.png');

  /// File path: assets/images/banner3.png
  AssetGenImage get banner3 => const AssetGenImage('assets/images/banner3.png');

  /// File path: assets/images/category_icon.svg
  String get categoryIcon => 'assets/images/category_icon.svg';

  /// File path: assets/images/doc2.png
  AssetGenImage get doc2 => const AssetGenImage('assets/images/doc2.png');

  /// File path: assets/images/doc_1.png
  AssetGenImage get doc1 => const AssetGenImage('assets/images/doc_1.png');

  /// File path: assets/images/doc_3.jpg
  AssetGenImage get doc3 => const AssetGenImage('assets/images/doc_3.jpg');

  /// File path: assets/images/doc_4.png
  AssetGenImage get doc4 => const AssetGenImage('assets/images/doc_4.png');

  /// File path: assets/images/doc_5.jpg
  AssetGenImage get doc5 => const AssetGenImage('assets/images/doc_5.jpg');

  /// File path: assets/images/ear_icon.svg
  String get earIcon => 'assets/images/ear_icon.svg';

  /// File path: assets/images/eye_icon.svg
  String get eyeIcon => 'assets/images/eye_icon.svg';

  /// File path: assets/images/facebook_icon.svg
  String get facebookIcon => 'assets/images/facebook_icon.svg';

  /// File path: assets/images/google_icon.svg
  String get googleIcon => 'assets/images/google_icon.svg';

  /// File path: assets/images/logo.jpg
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.jpg');

  /// File path: assets/images/notification_icon.svg
  String get notificationIcon => 'assets/images/notification_icon.svg';

  /// File path: assets/images/nouse_icon.svg
  String get nouseIcon => 'assets/images/nouse_icon.svg';

  /// File path: assets/images/onboarding1.jpg
  AssetGenImage get onboarding1 =>
      const AssetGenImage('assets/images/onboarding1.jpg');

  /// File path: assets/images/onboarding2.jpg
  AssetGenImage get onboarding2 =>
      const AssetGenImage('assets/images/onboarding2.jpg');

  /// File path: assets/images/onboarding3.jpg
  AssetGenImage get onboarding3 =>
      const AssetGenImage('assets/images/onboarding3.jpg');

  /// File path: assets/images/stethoscope_icon.svg
  String get stethoscopeIcon => 'assets/images/stethoscope_icon.svg';

  /// File path: assets/images/tooth_icon.svg
  String get toothIcon => 'assets/images/tooth_icon.svg';

  /// List of all assets
  List<dynamic> get values => [
    banner,
    banner2,
    banner3,
    categoryIcon,
    doc2,
    doc1,
    doc3,
    doc4,
    doc5,
    earIcon,
    eyeIcon,
    facebookIcon,
    googleIcon,
    logo,
    notificationIcon,
    nouseIcon,
    onboarding1,
    onboarding2,
    onboarding3,
    stethoscopeIcon,
    toothIcon,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
