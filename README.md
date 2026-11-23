# SonMap+ — Tải bộ cài

SonMap+ hỗ trợ chỉnh lý bản đồ địa chính trên MicroStation V8i: topology thửa, hợp thửa, cập nhật MDB và
xuất hồ sơ (trích lục, Mẫu 03, bảng tọa độ).

## Tải về

Vào mục **[Releases](../../releases/latest)**, tải tệp `SonMapPlus_V…_Full.zip` của bản mới nhất.

## Yêu cầu

- Windows 64-bit.
- MicroStation V8i (SELECTseries) đã cài và có giấy phép hợp lệ.
- Có mạng Internet khi đăng nhập lần đầu.

## Cài đặt

1. Giải nén toàn bộ tệp ZIP vào một thư mục.
2. Đóng MicroStation.
3. Nếu máy chưa có VBA 6.5 cho MicroStation, chạy `BoCai-VBA\Cai_VBA.cmd`.
   Máy đã có tệp `C:\Program Files (x86)\Common Files\Microsoft Shared\VBA\VBA6\VBE6.DLL` thì bỏ qua bước này.
4. Chạy `SonMapPlus_V…_Full_Setup.exe` và chờ cài xong.
5. Mở lối tắt **SonMap+** trên Desktop.

Cài bản mới đè lên bản cũ được; DGN, MDB và cài đặt của bạn được giữ nguyên.

## Tài khoản

Lần đầu mở SonMap+, bạn có hai lựa chọn:

- **Đăng ký** bằng email và mật khẩu, xác nhận email, rồi chờ quản trị duyệt. Sau khi được duyệt, đăng nhập để dùng
  bản đầy đủ. Chọn "Ghi nhớ đăng nhập" để không phải đăng nhập lại; SonMap+ tự gia hạn khi có mạng.
- **Dùng thử** 14 ngày, không cần tài khoản. Bản dùng thử chỉ để xem: hợp thửa, lưu thay đổi vào MDB và xuất hồ sơ bị khóa.

Mỗi tài khoản dùng được trên một số máy nhất định. Đổi máy thì liên hệ quản trị.

## Gặp lỗi

- Lỗi "unable to get IDE - 0x8004055b" trong MicroStation: máy thiếu VBA 6.5, chạy lại bước 3.
- Cài không xong: trình cài hiện đường dẫn nhật ký; gửi tệp đó cho quản trị.
- SonMap+ không mở: gửi tệp `%LOCALAPPDATA%\SonMapPlus\App\data\startup-error.log` (nếu có).

Kho này chỉ chứa bộ cài, không chứa mã nguồn.
