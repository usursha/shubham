
import 'dart:io';

import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

abstract class CertReader {
  static ByteData? certOld;
  static ByteData? certNew;
  static Future<void> initialize({required bool isOld}) async {
    // if(isOld){
    //   certOld = await rootBundle.load(Constants.sslCertificatePathOld);
    // }else{
    String certificatePath = ApiEndPoints().sslCertificatePathProd;

    if(FlavorConfig.isDevelopment() || FlavorConfig.isUAT())
    {
      certificatePath = ApiEndPoints().sslCertificatePathDev;
    }
      certNew = await rootBundle.load(certificatePath);
    // }
  }

  static ByteData? getOldCert() {
    return certOld;
  }

  static ByteData? getNewCert() {
    return certNew;
  }
}