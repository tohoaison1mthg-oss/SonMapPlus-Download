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
Đã có V10.46 trở lên thì cập nhật ngay trong SonMap+: **Công cụ → Kiểm tra cập nhật… → Tải và cài đặt**.

## Tài khoản

### Dùng thử (từ V10.40: đầy đủ chức năng, không cần chờ duyệt)

1. Mở SonMap+, nhập email và mật khẩu (ít nhất 6 ký tự), bấm **Đăng ký**.
2. Mở hộp thư, bấm đường link xác nhận (không thấy thư thì xem mục Spam/Thư rác).
3. Quay lại SonMap+, nhập email và mật khẩu vừa đăng ký, bấm **Dùng thử**.

Bản dùng thử:

- Dùng đủ mọi chức năng (xuất hồ sơ, lưu MDB, hợp thửa…) trong **7 ngày**, xuất tối đa **30 thửa**.
- Hồ sơ xuất có chữ **"BẢN DÙNG THỬ"** in chéo trên bản vẽ.
- Mỗi lần mở SonMap+ cần có Internet.
- Mỗi máy và mỗi email chỉ được dùng thử một lần.
- Số ngày và số thửa còn lại: **Công cụ → Tài khoản**.

### Dùng chính thức

Liên hệ quản trị, gửi kèm **email đã đăng ký** trong SonMap+. Khi tài khoản được kích hoạt, nhập email và mật khẩu
rồi bấm **Đăng nhập** (không bấm Dùng thử). Bản chính thức không giới hạn số thửa và hồ sơ không có chữ "BẢN DÙNG THỬ".
Chọn "Ghi nhớ đăng nhập" để không phải đăng nhập lại; SonMap+ tự gia hạn khi có mạng.

Mỗi tài khoản dùng được trên một số máy nhất định. Đổi máy thì liên hệ quản trị.
Bản V10.39 trở về trước không còn dùng thử được; hãy tải bản mới nhất.

## Gặp lỗi

- Lỗi "unable to get IDE - 0x8004055b" trong MicroStation: máy thiếu VBA 6.5, chạy lại bước 3.
- Cài không xong: trình cài hiện đường dẫn nhật ký; gửi tệp đó cho quản trị.
- **SonMap+ tự tắt ngay khi mở, hoặc Tạo topology báo `FormatException`** (máy Windows dùng dấu phẩy thập phân):
  đã sửa ở V10.48. Tải bản mới nhất ở mục Releases và cài đè lên bản cũ.
- Báo không nạp được phần kết nối MicroStation: V10.48 đã thử với V8i 08.11.09.578. Máy dùng bản V8i khác thì gửi
  nội dung thông báo cho quản trị.
- **V10.45 không mở, báo "SonMap+ khong khoi dong duoc"** (nhật ký có `bad screen distance "1.6111…"`): cách nhanh nhất là cài V10.48. Nếu chưa tải được bản mới thì tải
  [SuaLoi_KhoiDong_V10_45.cmd](https://github.com/tohoaison1mthg-oss/SonMapPlus-Download/raw/main/sua-loi/SuaLoi_KhoiDong_V10_45.cmd),
  bấm đúp để chạy (Windows hỏi thì chọn **More info → Run anyway**), thấy "DA SUA XONG" thì mở lại SonMap+.
  Không đụng tới DGN, MDB, cài đặt hay tài khoản.
- SonMap+ không mở: gửi tệp `%LOCALAPPDATA%\SonMapPlus\App\data\startup-error.log` (nếu có).

Kho này chỉ chứa bộ cài, không chứa mã nguồn.
