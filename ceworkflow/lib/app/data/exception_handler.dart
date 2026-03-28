import 'dart:developer';

import 'package:flutter/foundation.dart';

class ExceptionHandler {
  exceptionLog({required String msg})
  {
    if(kDebugMode)
    {
      log(msg);
    }
  }
}