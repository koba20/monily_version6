import 'dart:developer' show log;
import 'dart:io' show File;
import 'dart:typed_data' show Uint8List;

import 'package:collection/collection.dart' show IterableExtension;
import 'package:flutter/services.dart' show AssetManifest, rootBundle;
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart' as pp;

final pathProviderService = Get.find<PathProviderService>();

class PathProviderService extends GetxService {
  static String? _path;
  List<String> svgAssetsPath = [];
  final appIconFileName = 'logo.png';

  List<String> get countryFlags {
    return svgAssetsPath.where((element) => element.contains('countries')).toList();
  }

  String? countryFlagFromISOCode(String isoCode) {
    if (isoCode.length < 2) {
      return null;
    }

    return countryFlags.singleWhereOrNull(
      (element) => element.contains('${isoCode.substring(0, 2).toUpperCase()}.svg'),
    );
  }

  @override
  void onInit() {
    _init();
    _fetchAssetsManifest();
    _saveAppIconToTempDirectory();
    super.onInit();
  }

  static String get path {
    if (_path != null) {
      return _path!;
    } else {
      throw Exception('Path not initialized');
    }
  }

  static Future<void> _init() async {
    final dir = await pp.getApplicationDocumentsDirectory();
    _path = dir.path;
  }

  Future<void> _fetchAssetsManifest() async {
    final assetManifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final assets = assetManifest.listAssets();

    svgAssetsPath = assets
        .where(
          (String key) => key.startsWith('assets/svg') && key.endsWith('.svg'),
        )
        .toList();
  }

  /// Save file to temp directory,
  /// returns the file so it can be deleted after being used
  Future<File> saveToTemporaryDirectory({
    required String fileName,
    required Uint8List bytes,
  }) async {
    try {
      final tempDirPath = (await pp.getTemporaryDirectory()).path;

      final tempFile = File('$tempDirPath/$fileName');

      await tempFile.writeAsBytes(bytes);
      return tempFile;
    } catch (e) {
      throw Exception(
        'Error saving file to temporary directory: $e',
      );
    }
  }

  /// Delete file from temp directory,
  Future<void> deleteFromTemporaryDirectory(File file) async {
    try {
      await file.delete();
      log('File deleted from temporary directory: ${file.path}');
    } catch (e, s) {
      log(
        'Error deleting file from temporary directory: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  /// Save app icon file to temp directory,
  /// so that it can be used by content sharing util
  Future<void> _saveAppIconToTempDirectory() async {
    try {
      final tempDirPath = (await pp.getTemporaryDirectory()).path;

      final tempFile = File('$tempDirPath/$appIconFileName');

      if (!tempFile.existsSync()) {
        final bytes = await rootBundle.load('assets/png/logo.png');
        await tempFile.writeAsBytes(bytes.buffer.asUint8List());
        log('Saved app icon to temp directory');
      }
    } catch (e) {
      throw Exception(
        'Error saving file to temporary directory: $e',
      );
    }
  }
}
