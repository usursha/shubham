import 'package:flutter/material.dart';
import 'dart:html' as html;
import 'package:http/http.dart' as http;
import 'package:archive/archive_io.dart';

class WebImageDownloader {
  /// Downloads a single image from the given [url].
  ///
  /// Creates an anchor element and programmatically clicks it to trigger the download.
  Future<void> downloadSingleImage(String url, {String? fileName}) async {
    final a = html.AnchorElement(href: url);
    // Use the last part of the URL as a default filename if none is provided.
    a.download = fileName ?? url.split('/').last;
    a.click();
  }

  /// Fetches multiple images from a list of [urls], zips them,
  /// and triggers a download for the resulting zip file.
  ///
  /// Returns `true` on success and `false` on failure.
  Future<bool> downloadImagesAsZip(List<String> urls, {String zipFileName = 'images.zip'}) async {
    if (urls.isEmpty) {
      debugPrint("No URLs provided to download.");
      return false;
    }

    final archive = Archive();

    try {
      for (int i = 0; i < urls.length; i++) {
        final url = urls[i];
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          // Determine a unique filename for each image in the zip.
          final fileName = 'image_$i.${url.split('.').last.split('?').first}';
          archive.addFile(
            ArchiveFile(fileName, response.bodyBytes.length, response.bodyBytes),
          );
        } else {
          debugPrint('Failed to download image from $url. Status code: ${response.statusCode}');
          // Optionally, skip this file or stop the whole process.
        }
      }

      // Encode the archive into a zip format (a list of bytes).
      final zipEncoder = ZipEncoder();
      final zipData = zipEncoder.encode(archive);

      if (zipData == null) {
        debugPrint("Failed to encode zip file.");
        return false;
      }

      // Use dart:html to create a blob and trigger the download.
      final blob = html.Blob([zipData], 'application/zip');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", zipFileName)
        ..click();

      // Clean up the object URL.
      html.Url.revokeObjectUrl(url);
      return true;
    } catch (e) {
      debugPrint('An error occurred while creating the zip file: $e');
      return false;
    }
  }
}
