import 'dart:convert';
import 'package:universal_html/html.dart' as html;
import 'dart:typed_data';

class DownloadFileFromResponse {
  bool downLoadFile({required var base64Data, required String extension}) {
    // try{
    //   if(base64Data != null){
    //
    //     // Decode the Base64 string to bytes
    //     Uint8List bytes = base64.decode(base64Data);
    //
    //     // Create a blob object from the bytes
    //     html.Blob blob = html.Blob([bytes]);
    //
    //     // Create an anchor element with a download attribute and click it programmatically
    //     html.AnchorElement anchorElement = html.AnchorElement(href: html.Url.createObjectUrlFromBlob(blob));
    //     anchorElement.download = extension;
    //     anchorElement.click();
    //
    //   }
    // }catch(e){
    //   print("download exception ${e.toString()}");
    // }

    try {
      html.Blob blob;
      if (extension.endsWith('.csv')) {
        // Use plain text for CSV files
        blob = html.Blob([base64Data], 'text/csv');
      } else {
        // Decode the Base64 string to bytes for binary files
        Uint8List bytes = base64.decode(base64Data);
        blob = html.Blob([bytes], 'application/octet-stream');
      }
      // Create an anchor element with a download attribute and click it programmatically
      html.AnchorElement anchorElement = html.AnchorElement(href: html.Url.createObjectUrlFromBlob(blob));
      anchorElement.download = extension;
      anchorElement.click();
      html.Url.revokeObjectUrl(anchorElement.href!);
      return true;
    } catch (e) {
      print("Download exception: ${e.toString()}");
      return false;
    }
  }

  bool downLoadFile1({required var base64Data, required String extension}) {
    // try{
    //   if(base64Data != null){
    //
    //     // Decode the Base64 string to bytes
    //     Uint8List bytes = base64.decode(base64Data);
    //
    //     // Create a blob object from the bytes
    //     html.Blob blob = html.Blob([bytes]);
    //
    //     // Create an anchor element with a download attribute and click it programmatically
    //     html.AnchorElement anchorElement = html.AnchorElement(href: html.Url.createObjectUrlFromBlob(blob));
    //     anchorElement.download = extension;
    //     anchorElement.click();
    //
    //   }
    // }catch(e){
    //   print("download exception ${e.toString()}");
    // }

    try {
      html.Blob blob;
      // if (extension.endsWith('.csv')) {
      //   // Use plain text for CSV files
      //   blob = html.Blob([base64Data], 'text/csv');
      // } else {
      // Decode the Base64 string to bytes for binary files
      Uint8List bytes = base64.decode(base64Data);
      blob = html.Blob([bytes], 'application/octet-stream');
      // }
      // Create an anchor element with a download attribute and click it programmatically
      html.AnchorElement anchorElement = html.AnchorElement(href: html.Url.createObjectUrlFromBlob(blob));
      anchorElement.download = extension;
      anchorElement.click();
      html.Url.revokeObjectUrl(anchorElement.href!);
      return true;
    } catch (e, st) {
      print(st);
      print("Download exception: ${e.toString()}");
      return false;
    }
  }
}
