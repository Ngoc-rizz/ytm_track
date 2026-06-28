# YTM Tracker (YouTube Music Tracker)

Ứng dụng Flutter theo dõi và phân tích dữ liệu nghe nhạc trên YouTube Music.

---

## Hướng dẫn cài đặt nhanh (Getting Started)

Vì dự án sử dụng cơ chế bảo mật thông tin cấu hình qua biến môi trường để tránh lộ mã khóa khi đẩy lên Git, bạn cần tạo file cấu hình môi trường chạy cục bộ.

### Bước 1: Tạo file cấu hình `config.json`

Tạo một file tên là `config.json` nằm ngay tại **thư mục gốc** của dự án (ngang hàng với `pubspec.yaml`). Nội dung file như sau:

```json
{
  "BASE_URL": "https://yt-track.onrender.com",
  "GOOGLE_SERVER_CLIENT_ID": "YOUR_GOOGLE_SERVER_CLIENT_ID"
}
```

*Lưu ý: File này đã được thêm vào `.gitignore` nên sẽ không bị push lên Git repo công cộng.*

### Bước 2: Chạy ứng dụng

Bạn cần truyền file `config.json` khi chạy ứng dụng bằng các lệnh sau:

* **Chạy ứng dụng (Debug):**
  ```bash
  flutter run --dart-define-from-file=config.json
  ```

* **Xây dựng ứng dụng (Build Release APK):**
  ```bash
  flutter build apk --dart-define-from-file=config.json
  ```

---

## 🛠 Cấu hình VS Code (Khuyên dùng)

Để chạy dự án bằng phím **F5** trên VS Code một cách nhanh chóng mà không cần gõ lệnh terminal, hãy tạo hoặc cập nhật file `.vscode/launch.json` với cấu hình sau:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "ytm_tracker",
      "program": "lib/main.dart",
      "request": "launch",
      "type": "dart",
      "args": [
        "--dart-define-from-file",
        "config.json"
      ]
    }
  ]
}
```

---

## Tính năng chính (Key Features)

* **Google Authentication:** Đăng nhập an toàn qua tài khoản Google bằng `google_sign_in`.
* **Music Analytics:** Phân tích thời gian nghe nhạc, danh sách nhạc nghe nhiều nhất dưới dạng biểu đồ trực quan (`fl_chart` & `syncfusion_flutter_charts`).
* **Personalized Settings:** Tùy biến hình nền ứng dụng, điều chỉnh độ mờ (opacity) của background, và tùy chỉnh font chữ hệ thống qua Google Fonts.
* **Secure Storage:** Lưu trữ Access Token an toàn bằng `flutter_secure_storage`.
* **State Management:** Quản lý trạng thái ứng dụng đồng bộ, hiệu quả với `flutter_riverpod`.
