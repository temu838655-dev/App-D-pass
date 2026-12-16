import 'dart:io';
import 'package:flutter/services.dart';

class WifiNetwork {
  const WifiNetwork({required this.ssid, required this.bssid, required this.frequencyMhz, required this.levelDbm, required this.capabilities, required this.ageMs});
  final String ssid, bssid, capabilities;
  final int frequencyMhz, levelDbm, ageMs;
  factory WifiNetwork.fromMap(Map<Object?, Object?> map) => WifiNetwork(
    ssid: map['ssid'] as String? ?? '', bssid: map['bssid'] as String? ?? '',
    frequencyMhz: map['frequencyMhz'] as int? ?? 0, levelDbm: map['levelDbm'] as int? ?? 0,
    capabilities: map['capabilities'] as String? ?? 'Unknown', ageMs: map['ageMs'] as int? ?? 0,
  );
}
class WifiScanResult {
  const WifiScanResult({required this.status, required this.message, this.networks = const [], this.isFresh = false});
  final String status, message;
  final List<WifiNetwork> networks;
  final bool isFresh;
  factory WifiScanResult.fromMap(Map<Object?, Object?> map) {
    final raw = map['networks'] as List<Object?>? ?? const [];
    return WifiScanResult(
      status: map['status'] as String? ?? 'unknown',
      message: map['message'] as String? ?? 'Không có thông tin trạng thái.',
      networks: raw.whereType<Map<Object?, Object?>>().map(WifiNetwork.fromMap).toList(growable: false),
      isFresh: map['isFresh'] as bool? ?? false,
    );
  }
}
class WifiScanService {
  static const MethodChannel _channel = MethodChannel('huydayy/wifi_scanner');
  Future<WifiScanResult> scanNearbyNetworks() async {
    if (!Platform.isAndroid) {
      return WifiScanResult(
        status: Platform.isIOS ? 'ios_restricted' : 'unsupported',
        message: Platform.isIOS
          ? 'iOS không cho ứng dụng thông thường liệt kê Wi-Fi lân cận. Chỉ có thể kiểm tra mạng hiện tại khi đáp ứng entitlement và điều kiện hệ thống.'
          : 'Nền tảng này chưa được hỗ trợ.',
      );
    }
    try {
      final map = await _channel.invokeMapMethod<Object?, Object?>('scanNearbyNetworks');
      if (map == null) return const WifiScanResult(status: 'empty_response', message: 'Thiết bị không trả về dữ liệu quét.');
      return WifiScanResult.fromMap(map);
    } on MissingPluginException {
      return const WifiScanResult(status: 'native_unavailable', message: 'Chưa tích hợp mô-đun Android native trong bản cài đặt này.');
    } on PlatformException catch (error) {
      return WifiScanResult(status: error.code, message: error.message ?? 'Không thể quét Wi-Fi.');
    }
  }
}
