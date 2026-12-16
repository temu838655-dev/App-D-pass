package com.huydayy.wifi_scanner

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.location.LocationManager
import android.net.wifi.WifiManager
import android.os.Build
import android.os.SystemClock
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "huydayy/wifi_scanner"
    private val permissionRequestCode = 7412
    private var pendingResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "scanNearbyNetworks" -> scanNearbyNetworks(result)
                    else -> result.notImplemented()
                }
            }
    }

    private fun scanNearbyNetworks(result: MethodChannel.Result) {
        if (pendingResult != null) {
            result.error("scan_in_progress", "Một yêu cầu quét đang được xử lý.", null)
            return
        }
        val permission = Manifest.permission.ACCESS_FINE_LOCATION
        if (ContextCompat.checkSelfPermission(this, permission) != PackageManager.PERMISSION_GRANTED) {
            pendingResult = result
            ActivityCompat.requestPermissions(this, arrayOf(permission), permissionRequestCode)
            return
        }
        performScan(result)
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != permissionRequestCode) return
        val result = pendingResult
        pendingResult = null
        if (result == null) return
        if (grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) performScan(result)
        else result.success(mapOf("status" to "permission_denied", "message" to "Cần cấp quyền vị trí khi dùng ứng dụng để Android cho phép đọc kết quả quét Wi-Fi.", "networks" to emptyList<Map<String, Any>>(), "isFresh" to false))
    }

    private fun performScan(result: MethodChannel.Result) {
        val locationManager = getSystemService(Context.LOCATION_SERVICE) as LocationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P && !locationManager.isLocationEnabled) {
            result.success(mapOf("status" to "location_disabled", "message" to "Hãy bật Dịch vụ vị trí để Android cung cấp kết quả quét Wi-Fi.", "networks" to emptyList<Map<String, Any>>(), "isFresh" to false))
            return
        }
        val wifiManager = applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
        if (!wifiManager.isWifiEnabled) {
            result.success(mapOf("status" to "wifi_disabled", "message" to "Wi-Fi đang tắt. Hãy bật Wi-Fi rồi thử lại.", "networks" to emptyList<Map<String, Any>>(), "isFresh" to false))
            return
        }
        val started = try { wifiManager.startScan() } catch (_: SecurityException) {
            result.error("permission_denied", "Android từ chối quyền quét Wi-Fi.", null)
            return
        }
        val nowMicros = SystemClock.elapsedRealtimeNanos() / 1000L
        val networks = try {
            wifiManager.scanResults.map { item ->
                mapOf(
                    "ssid" to item.SSID, "bssid" to item.BSSID,
                    "frequencyMhz" to item.frequency, "levelDbm" to item.level,
                    "capabilities" to item.capabilities,
                    "ageMs" to ((nowMicros - item.timestamp).coerceAtLeast(0L) / 1000L).toInt()
                )
            }
        } catch (_: SecurityException) {
            result.error("permission_denied", "Không thể đọc kết quả quét Wi-Fi.", null)
            return
        }
        result.success(mapOf(
            "status" to if (started) "scan_requested" else "scan_throttled_or_unavailable",
            "message" to if (started) "Đã yêu cầu Android quét. Kết quả trả về có thể vẫn là dữ liệu lưu đệm." else "Android giới hạn hoặc từ chối lần quét mới; danh sách có thể là dữ liệu cũ.",
            "networks" to networks, "isFresh" to false
        ))
    }
}
