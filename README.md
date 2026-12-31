# Tạo file IPA và cài lên iPhone (iOS 15 trở lên)

## 1. Build IPA (không cần máy Mac, làm trên máy tính)
1. Tạo tài khoản GitHub, tạo một repository mới.
2. Giải nén gói này, đưa TOÀN BỘ nội dung lên repo (giữ đúng thư mục `ios`, `web`, `.github`).
   Thư mục `.github` là thư mục ẩn. Nếu trang web không nhận, chọn "Add file > Create new file",
   đặt tên `.github/workflows/build-ipa.yml` rồi dán nội dung file đó vào.
3. Vào tab **Actions > Build IPA > Run workflow**.
4. Khi có dấu tích xanh, mở lần chạy đó, tải `VanDinhKyDao-ipa` ở mục Artifacts và giải nén để lấy `.ipa`.

## 2. Cài lên iPhone
IPA này chưa ký. Dùng Sideloadly hoặc AltStore trên máy tính, đăng nhập Apple ID của bạn để ký và cài.
Trên iPhone: tin cậy nhà phát triển trong Cài đặt > Cài đặt chung > VPN & Quản lý thiết bị,
và bật Chế độ nhà phát triển (Developer Mode) nếu máy yêu cầu.

Với Apple ID miễn phí, app hết hạn sau 7 ngày và phải cài/làm mới lại.
Muốn dùng lâu dài hoặc đưa lên App Store cần tài khoản Apple Developer trả phí.

## Lưu ý
- App chạy hoàn toàn offline sau khi cài.
- Nếu không nghe tiếng, kiểm tra công tắc im lặng.
- Gói này chưa được build thử trên macOS. Nếu Actions báo đỏ, hãy gửi lại log lỗi.
