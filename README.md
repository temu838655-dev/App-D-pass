# HUY ĐÂYY WiFi Scanner

Ứng dụng Flutter đa nền tảng Android và iOS, giao diện tiếng Việt, ưu tiên xử lý ngoại tuyến và bảo vệ dữ liệu cục bộ.

## Trạng thái

- Phiên bản nền tảng: 0.1.0
- Giai đoạn hiện tại: Giai đoạn 1 – Nền tảng Flutter, giao diện khung và CI.
- Trạng thái phát hành: Chưa phát hành.

## Phạm vi sản phẩm

- Tổng quan kết nối Wi-Fi.
- Quét và phân tích Wi-Fi theo quyền API của từng hệ điều hành.
- Phân tích bảo mật và chất lượng tín hiệu.
- Quản lý Wordlist TXT/CSV trong kho mã hóa cục bộ.
- Hỗ trợ khôi phục/chia sẻ thông tin mạng do người dùng sở hữu hoặc được ủy quyền.

Ứng dụng không bẻ khóa WPA/WPA2/WPA3, không tự động thử hàng loạt mật khẩu lên mạng không thuộc quyền quản lý của người dùng.

## Cấu trúc

```text
lib/
  app.dart
  main.dart
  core/theme/
  features/
    dashboard/
    scanner/
    security/
    wordlist/
    recovery/
test/
.github/workflows/
```

## Chạy dự án

Cần cài Flutter stable và Dart tương thích.

```bash
flutter pub get
flutter analyze
flutter test
```

CI sử dụng mã thoát mặc định của Flutter Analyzer: warning và error làm job thất bại; các thông báo info được ghi nhận nhưng không tự động nâng thành lỗi.

Các thư mục native Android/iOS và tích hợp Wi-Fi thực tế sẽ được bổ sung ở các giai đoạn tiếp theo.

## Lộ trình

1. Giai đoạn 1: nền tảng, giao diện tiếng Việt, kiểm thử widget và CI.
2. Giai đoạn 2: tích hợp native Wi-Fi trên Android/iOS.
3. Giai đoạn 3: phân tích tín hiệu, kênh và bảo mật.
4. Giai đoạn 4: Wordlist TXT/CSV, mã hóa và kiểm thử phục hồi dữ liệu.
5. Giai đoạn 5: quy trình khôi phục được ủy quyền, QR và lịch sử.
6. Giai đoạn 6: kiểm thử thiết bị thật, tối ưu và chuẩn bị phát hành.
