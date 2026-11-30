package com.meshcore.mcoadvanced

import android.content.Context
import android.location.LocationManager
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel

/** Queries system location state without contacting Google Play Services. */
class PhoneLocationBridge : FlutterPlugin {
    private var channel: MethodChannel? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "mco_advanced/phone_location").also {
            it.setMethodCallHandler { call, result ->
                if (call.method != "isLocationServiceEnabled") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                try {
                    val manager = context.getSystemService(Context.LOCATION_SERVICE) as? LocationManager
                    val enabled = if (manager == null) {
                        false
                    } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                        manager.isLocationEnabled
                    } else {
                        manager.isProviderEnabled(LocationManager.GPS_PROVIDER) ||
                            manager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)
                    }
                    result.success(enabled)
                } catch (_: Exception) {
                    result.error("location_service_unavailable", "Cannot read system location state", null)
                }
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null)
        channel = null
    }
}
