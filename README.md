# HiTV Admin iOS

1. Tạo repository GitHub Private, tải toàn bộ nội dung thư mục này vào root (codemagic.yaml phải nằm ở root).
2. Kết nối repository với Codemagic, chọn workflow hitv-ios và chạy build.
3. Tải HiTVAdmin.ipa từ artifacts. Đây là IPA chưa ký; cần ký và cấp provisioning hợp lệ cho thiết bị bằng phương thức Apple hỗ trợ trước khi cài.
4. Giữ Apps Script ở chế độ riêng tư. Đăng nhập Google trong trình duyệt hệ thống. Nếu đăng nhập tích hợp không hoạt động, mở URL bằng Safari.
5. Face ID/Touch ID/mật mã chỉ là lớp khóa cục bộ, không thay thế xác thực Google. App khóa lại khi chạy nền.
6. URL nằm trong HiTVAdmin/ContentView.swift. Không lưu key quản trị hay mật khẩu trong source.

Source chưa được biên dịch bằng Xcode; cần kiểm tra build và đăng nhập trên iPhone thật. Giao diện web do Apps Script cung cấp, có thanh Safari. Không sửa dữ liệu Google Sheets.
