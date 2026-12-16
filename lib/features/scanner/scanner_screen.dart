import 'package:flutter/material.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text('Quét Wi-Fi', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
        SizedBox(height: 8),
        Text('Danh sách mạng sẽ xuất hiện sau khi tích hợp bộ quét native ở Giai đoạn 2.'),
        SizedBox(height: 20),
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.radar, size: 56, color: Color(0xFF398BFF)),
                SizedBox(height: 12),
                Text('Chưa bắt đầu quét', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 6),
                Text(
                  'Không hiển thị dữ liệu giả. Android và iOS sẽ được xử lý riêng theo quyền API.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
