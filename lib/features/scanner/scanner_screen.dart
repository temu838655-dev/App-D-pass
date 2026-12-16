import 'package:flutter/material.dart';
import 'wifi_scan_service.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});
  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}
class _ScannerScreenState extends State<ScannerScreen> {
  final WifiScanService _service = WifiScanService();
  WifiScanResult? _result;
  bool _isScanning = false;
  Future<void> _scan() async {
    setState(() => _isScanning = true);
    final result = await _service.scanNearbyNetworks();
    if (!mounted) return;
    setState(() { _result = result; _isScanning = false; });
  }
  @override
  Widget build(BuildContext context) {
    final result = _result;
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Quét Wi-Fi', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('Quét mạng lân cận trên Android theo quyền hệ thống. iOS bị giới hạn bởi API công khai.'),
      const SizedBox(height: 20),
      Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
        const Icon(Icons.radar, size: 56, color: Color(0xFF398BFF)),
        const SizedBox(height: 12),
        Text(result?.message ?? 'Sẵn sàng kiểm tra mạng Wi-Fi lân cận.', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
        if (result != null) ...[
          const SizedBox(height: 6),
          Text('Trạng thái: ' + result.status + (result.isFresh ? ' • Dữ liệu mới' : ' • Có thể là dữ liệu lưu đệm'), textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
        ],
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _isScanning ? null : _scan,
          icon: _isScanning ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.wifi_find),
          label: Text(_isScanning ? 'Đang kiểm tra...' : 'Quét Wi-Fi'),
        ),
      ]))),
      if (result != null && result.networks.isNotEmpty) ...[
        const SizedBox(height: 16),
        Text('Tìm thấy ' + result.networks.length.toString() + ' mạng', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        for (final network in result.networks)
          Card(child: ListTile(
            leading: const Icon(Icons.wifi),
            title: Text(network.ssid.isEmpty ? '(SSID ẩn)' : network.ssid),
            subtitle: Text(network.capabilities + ' • ' + network.frequencyMhz.toString() + ' MHz • ' + network.levelDbm.toString() + ' dBm • ' + (network.ageMs ~/ 1000).toString() + 's'),
            trailing: const Icon(Icons.chevron_right),
          )),
      ],
    ]);
  }
}
