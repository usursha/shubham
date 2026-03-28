package com.hpy.ceworkflow

import io.flutter.embedding.android.FlutterActivity
import android.app.Activity
import androidx.annotation.NonNull
import com.hpy.ceworkflow.ProxyUtils
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity: FlutterActivity() {

    private val CHANNEL = "flutter.native/helper"

      override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine)
    {
        GeneratedPluginRegistrant.registerWith(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler{
                call, result ->
            when {
                call.method.equals("ManualProxy") -> {
                    checkProxy(call, result)
                }
            }
        }
    }

    private fun checkProxy(call: MethodCall, result: MethodChannel.Result) {
        val isProxyEnabled = ProxyUtils.isManualProxyEnabled(this)
        result.success(isProxyEnabled)
    }
}
