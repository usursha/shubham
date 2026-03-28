package com.hpy.ceworkflow

import android.content.Context
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.os.Build

class ProxyUtils {
    companion object{
        fun isManualProxyEnabled(context: Context): Boolean {
            try {
                // Get the active network info
                val cm =
                    context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
                val activeNetwork = cm.activeNetworkInfo

                // Check if the network is available
                if (activeNetwork != null && activeNetwork.isConnected) {
                    // Check if the active network uses a proxy
                    if (activeNetwork.type == ConnectivityManager.TYPE_WIFI || activeNetwork.type == ConnectivityManager.TYPE_MOBILE) {
                        val proxyHost = System.getProperty("http.proxyHost")
                        val proxyPort = System.getProperty("http.proxyPort")

                        // Check if proxyHost and proxyPort are not null or empty
                        if (proxyHost != null && proxyHost.isNotEmpty() && proxyPort != null && proxyPort.isNotEmpty()) {
//                        Log.d("ProxyUtils", "Manual proxy is enabled");
                            return true
                        }
                    }
                }
            } catch (e: Exception) {
//            Log.e("ProxyUtils", "Error checking manual proxy", e);
            }

//        Log.d("ProxyUtils", "Manual proxy is not enabled");
            return false
        }

    }
}