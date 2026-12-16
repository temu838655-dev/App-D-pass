import 'package:flutter_test/flutter_test.dart';
import 'package:huydayy_wifi_scanner/app.dart';

void main() {
  testWidgets('Ứng dụng hiển thị trang tổng quan tiếng Việt', (tester) async {
    await tester.pumpWidget(const HuyDayyWifiScannerApp());

    expect(find.text('HUY ĐÂYY WiFi Scanner'), findsOneWidget);
    expect(find.text('Mạng của bạn, trong tầm kiểm soát.'), findsOneWidget);
    expect(find.text('Chưa kiểm tra'), findsOneWidget);
  });

  testWidgets('Có thể chuyển đến màn hình Wordlist', (tester) async {
    await tester.pumpWidget(const HuyDayyWifiScannerApp());

    await tester.tap(find.text('Wordlist'));
    await tester.pumpAndSettle();

    expect(find.text('Kho mật khẩu Wordlist'), findsOneWidget);
    expect(find.text('Kho Wordlist chưa được khởi tạo'), findsOneWidget);
  });

  testWidgets('Có thể mở màn hình quét Wi-Fi', (tester) async {
    await tester.pumpWidget(const HuyDayyWifiScannerApp());

    await tester.tap(find.text('Quét Wi-Fi'));
    await tester.pumpAndSettle();

    expect(find.text('Chưa bắt đầu quét'), findsOneWidget);
  });
}
