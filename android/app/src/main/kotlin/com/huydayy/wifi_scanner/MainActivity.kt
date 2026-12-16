package com.huydayy.wifi_scanner

import android.Manifest
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.location.LocationManager
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "huydayy/wifi_scanner"
    private val permissionRequestCode = 7412
    private val scanTimeoutMs = 12_000L
    private val mainHandler = Handler(Looper.getMainLooper())
    private var pendingResult: MethodChannel.Result? = null
    private var scanReceiver: BroadcastReceiver? = null
    private var receiverRegistered = false
    private var scanTimeout: Runnable? = null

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
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION)
            != PackageManager.PERMISSION_GRANTED
        ) {
            pendingResult = result
            ActivityCompat.requestPermissions(
                this,
                arrayOf(Manifest.permission.ACCESS_FINE_LOCATION),
                permissionRequestCode
            )
            return
        }
        performScan(result)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != permissionRequestCode) return
        val result = pendingResult
        pendingResult = null
        if (result == null) return
        if (grantResults.isNotEmpty() &&
            grantResults[0] == PackageManager.PERMISSION_GRANTED
        ) {
            performScan(result)
        } else {
            result.success(statusMap(
                "permission_denied",
                "Cần cấp quyền vị trí khi dùng ứng dụng để Android cho phép đọc kết quả quét Wi-Fi."
            ))
        }
    }

    private fun performScan(result: MethodChannel.Result) {
        val locationManager = getSystemService(Context.LOCATION_SERVICE) as LocationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P && !locationManager.isLocationEnabled) {
            result.success(statusMap(
                "location_disabled",
                "Hãy bật Dịch vụ vị trí để Android cung cấp kết quả quét Wi-Fi."
            ))
            return
        }

        val wifiManager = applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
        if (!wifiManager.isWifiEnabled) {
            result.success(statusMap("wifi_disabled", "Wi-Fi đang tắt. Hãy bật Wi-Fi rồi thử lại."))
            return
        }

        pendingResult = result
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context?, intent: Intent?) {
                val updated = intent?.getBooleanExtra(WifiManager.EXTRA_RESULTS_UPDATED, false) == true
                finishScan(
                    wifiManager,
                    if (updated) "scan_completed" else "scan_not_updated",
                    if (updated) "Đã nhận kết quả quét Wi-Fi mới từ Android."
                    else "Android không cập nhật kết quả mới; đang hiển thị dữ liệu gần nhất.",
                    updated
                )
            }
        }
        scanReceiver = receiver
        try {
            ContextCompat.registerReceiver(
                this,
                receiver,
                IntentFilter(WifiManager.SCAN_RESULTS_AVAILABLE_ACTION),
                ContextCompat.RECEIVER_NOT_EXPORTED
            )
            receiverRegistered = true
        } catch (_: Exception) {
            pendingResult = null
            scanReceiver = null
            result.error("receiver_registration_failed", "Không thể đăng ký nhận kết quả quét Wi-Fi.", null)
            return
        }

        val started = try {
            wifiManager.startScan()
        } catch (_: SecurityException) {
            finishWithError("permission_denied", "Android từ chối quyền quét Wi-Fi.")
            return
        }

        if (!started) {
            finishScan(
                wifiManager,
                "scan_throttled_or_unavailable",
                "Android giới hạn hoặc từ chối lần quét mới; đang hiển thị dữ liệu gần nhất.",
                false
            )
            return
        }

        val timeout = Runnable {
            finishScan(
                wifiManager,
                "scan_timeout",
                "Android chưa gửi kết quả quét trong thời gian chờ; dữ liệu có thể đã cũ.",
                false
            )
        }
        scanTimeout = timeout
        mainHandler.postDelayed(timeout, scanTimeoutMs)
    }

    private fun finishScan(
        wifiManager: WifiManager,
        status: String,
        message: String,
        isFresh: Boolean
    ) {
        val result = pendingResult ?: return
        val nowMicros = SystemClock.elapsedRealtimeNanos() / 1000L
        val networks = try {
            wifiManager.scanResults.map { item ->
                mapOf(
                    "ssid" to item.SSID,
                    "bssid" to item.BSSID,
                    "frequencyMhz" to item.frequency,
                    "levelDbm" to item.level,
                    "capabilities" to item.capabilities,
                    "ageMs" to ((nowMicros - item.timestamp).coerceAtLeast(0L) / 1000L).toInt()
                )
            }
        } catch (_: SecurityException) {
            finishWithError("permission_denied", "Không thể đọc kết quả quét Wi-Fi.")
            return
        }
        cleanupScan()
        result.success(mapOf(
            "status" to status,
            "message" to message,
            "networks" to networks,
            "isFresh" to isFresh
        ))
    }

    private fun statusMap(status: String, message: String): Map<String, Any> = mapOf(
        "status" to status,
        "message" to message,
        "networks" to emptyList<Map<String, Any>>(),
        "isFresh" to false
    )

    private fun finishWithError(code: String, message: String) {
        val result = pendingResult ?: return
        cleanupScan()
        result.error(code, message, null)
    }

    private fun cleanupScan() {
        scanTimeout?.let(mainHandler::removeCallbacks)
        scanTimeout = null
        if (receiverRegistered) {
            try {
                scanReceiver?.let(::unregisterReceiver)
            } catch (_: IllegalArgumentException) {
                // Receiver was already unregistered by the platform.
            }
        }
        receiverRegistered = false
        scanReceiver = null
        pendingResult = null
    }

    override fun onDestroy() {
        if (pendingResult != null) {
            cleanupScan()
        }
        super.onDestroy()
    }
}
