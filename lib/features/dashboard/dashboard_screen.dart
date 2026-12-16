import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Mạng của bạn, trong tầm kiểm soát.',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(
          'Công cụ phân tích Wi-Fi và kiểm tra bảo mật trên thiết bị của bạn.',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.wifi, color: Color(0xFF27D6B0), size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Trạng thái kết nối',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Chưa kiểm tra',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Giai đoạn 1 đang xây dựng nền tảng. Chưa có dữ liệu Wi-Fi giả lập.',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Công cụ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        const _ToolTile(
          icon: Icons.wifi_find,
          title: 'Quét Wi-Fi',
          subtitle: 'Phát hiện mạng theo quyền hệ điều hành.',
        ),
        const _ToolTile(
          icon: Icons.shield,
          title: 'Phân tích bảo mật',
          subtitle: 'Đánh giá cấu hình và chất lượng kết nối.',
        ),
        const _ToolTile(
          icon: Icons.lock,
          title: 'Kho Wordlist mã hóa',
          subtitle: 'Quản lý danh sách TXT và CSV ngoại tuyến.',
        ),
        const _ToolTile(
          icon: Icons.qr_code,
          title: 'Khôi phục và chia sẻ',
          subtitle: 'Quản lý thông tin mạng bạn được phép sử dụng.',
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.verified_user_outlined, color: Color(0xFF27D6B0)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Quyền riêng tư: dữ liệu nhạy cảm được xử lý cục bộ. Ứng dụng không bẻ khóa hoặc thử mật khẩu hàng loạt trên mạng không thuộc quyền quản lý của bạn.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF398BFF)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
