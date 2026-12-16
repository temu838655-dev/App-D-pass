import 'package:flutter/material.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text('Phân tích bảo mật', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
        SizedBox(height: 8),
        Text('Kiểm tra loại mã hóa, cấu hình mạng, tín hiệu và rủi ro khi có dữ liệu thật.'),
        SizedBox(height: 18),
        _CheckItem(title: 'Chuẩn bảo mật Wi-Fi', detail: 'Chờ tích hợp dữ liệu hệ thống'),
        _CheckItem(title: 'Cường độ tín hiệu', detail: 'Chờ bộ phân tích tín hiệu'),
        _CheckItem(title: 'Kiểm tra mạng nội bộ', detail: 'Sẽ triển khai ở giai đoạn sau'),
        _CheckItem(title: 'Đánh giá mật khẩu', detail: 'Dùng dữ liệu do chủ mạng cung cấp'),
      ],
    );
  }
}

class _CheckItem extends StatelessWidget {
  const _CheckItem({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.pending_outlined, color: Color(0xFFFFC857)),
        title: Text(title),
        subtitle: Text(detail),
      ),
    );
  }
}
