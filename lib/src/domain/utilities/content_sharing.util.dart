import 'dart:async' show Future;
import 'dart:developer' show log;
import 'dart:typed_data' show Uint8List;

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart' as pp;
import 'package:share_plus/share_plus.dart';
import 'package:rovvo/src/domain/services/path_provider.services.dart';
import 'package:rovvo/src/domain/services/services.dart';

/// This is the util class for content sharing
class ContentSharingUtil {
  factory ContentSharingUtil() {
    return _instance;
  }
  ContentSharingUtil._privateConstructor();
  static final ContentSharingUtil _instance = ContentSharingUtil._privateConstructor();

  static final _sharePlus = SharePlus.instance;

  /// Shares a text message using share_plus
  static Future<ShareResult?> shareText(String text, {String? subject}) async {
    try {
      final tempDirPath = (await pp.getTemporaryDirectory()).path;

      final appIconFilePath = '$tempDirPath/${pathProviderService.appIconFileName}';

      final result = await _sharePlus.share(
        ShareParams(
          text: text,
          subject: subject ?? 'Shared from Rovvo',
          previewThumbnail: XFile(appIconFilePath),
        ),
      );

      return result;
    } catch (e, stack) {
      log('Error sharing text: $e', stackTrace: stack);
    }

    return null;
  }

  /// Shares file
  static Future<ShareResult?> shareFile({
    required String fileName,
    String? filePath,
    Uint8List? fileBytes,
    String? text,
    String? title,
    String? subject,
    String mimeType = 'application/pdf',
  }) async {
    try {
      final fileToBeShared = fileBytes?.isNotEmpty ?? false
          ? XFile.fromData(
              fileBytes!,
              mimeType: mimeType,
              name: fileName,
            )
          : filePath?.isNotEmpty ?? false
          ? XFile(
              filePath!,
              bytes: fileBytes,
              mimeType: mimeType,
              name: fileName,
            )
          : null;

      if (fileToBeShared == null) {
        return null;
      }

      // necessary for iPads
      final box = navigationService.navigationContext?.findRenderObject() as RenderBox?;

      final result = await _sharePlus.share(
        ShareParams(
          text: text,
          subject: subject,
          title: title,
          previewThumbnail: fileToBeShared,
          files: [
            fileToBeShared,
          ],
          fileNameOverrides: [
            fileName,
          ],
          sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
        ),
      );

      return result;
    } catch (e, stack) {
      log('Error sharing files: $e', stackTrace: stack);
    }

    return null;
  }
}
