import 'package:flutter/material.dart';

class WordlistScreen extends StatelessWidget {
  const WordlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text('Kho mật khẩu Wordlist', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
        SizedBox(height: 8),
        Text('Quản lý danh sách TXT và CSV. Dữ liệu sẽ được mã hóa trước khi lưu ở thiết bị.'),
        SizedBox(height: 18),
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.enhanced_encryption, size: 52, color: Color(0xFF27D6B0)),
                SizedBox(height: 12),
                Text('Kho Wordlist chưa được khởi tạo', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 6),
                Text(
                  'Bộ nhập tệp, bộ lọc trùng lặp và kho mã hóa sẽ được triển khai và kiểm thử riêng trước khi kích hoạt.',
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
