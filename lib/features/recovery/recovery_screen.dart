import 'package:flutter/material.dart';

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text('Khôi phục mật khẩu', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
        SizedBox(height: 8),
        Text('Hỗ trợ lấy lại hoặc chia sẻ thông tin của mạng bạn sở hữu hay được phép quản lý.'),
        SizedBox(height: 18),
        Card(
          child: Padding(
            padding: EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.qr_code_2, color: Color(0xFF398BFF)),
                  title: Text('Chia sẻ bằng mã QR'),
                  subtitle: Text('Tạo mã QR từ thông tin mạng do bạn cung cấp.'),
                ),
                Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.router, color: Color(0xFF398BFF)),
                  title: Text('Hướng dẫn khôi phục qua router'),
                  subtitle: Text('Các bước kiểm tra cấu hình quản trị mạng của bạn.'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
