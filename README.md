# Tiệm Nhà Meo — đồng bộ nhiều thiết bị

Website sử dụng Supabase làm cơ sở dữ liệu chung. GitHub Pages vẫn là nơi lưu trữ giao diện; Supabase lưu dữ liệu outfit.

## Bước 1 — Tạo Supabase project
1. Tạo project tại https://supabase.com/dashboard
2. Mở **Project Settings → API** (hoặc API Keys).
3. Sao chép **Project URL** (chỉ lấy đến `.supabase.co`, không thêm `/rest/v1/`) và **publishable/anon key** (KHÔNG dùng service_role/secret key).

## Bước 2 — Tạo bảng
Mở **SQL Editor** trong Supabase và chạy toàn bộ nội dung file `supabase-setup.sql`.
Bảng cho phép mọi người đọc dữ liệu, nhưng chỉ tài khoản đã đăng nhập mới được thêm/sửa/xóa.

## Bước 3 — Tạo tài khoản quản trị
Trong Supabase: **Authentication → Users → Add user**. Tạo email và mật khẩu quản trị. Tắt public signups nếu không cần thêm người quản trị.

## Bước 4 — Điền cấu hình công khai vào index.html
Tìm dòng:
```js
const CLOUD={url:"https://YOUR-PROJECT.supabase.co",anonKey:"YOUR-PUBLISHABLE-KEY"};
```
Điền Project URL và publishable/anon key vào hai dấu ngoặc kép tương ứng. Đây là khóa public dùng ở trình duyệt; bảo mật được thực thi bằng RLS, không phải giấu key.

## Bước 5 — Commit lên GitHub
Commit `index.html`. GitHub Actions sẽ tự triển khai lại Pages.
Mở website → **Quản trị** → đăng nhập bằng email/mật khẩu vừa tạo.

## Chuyển dữ liệu cũ lên cloud
Sau khi kết nối và đăng nhập, vào **Cài đặt & dữ liệu**. Nút tải cloud chỉ tải dữ liệu đang có; để đưa dữ liệu cũ của trình duyệt lên cloud, dùng Xuất JSON trước khi cấu hình, sau đó nhập JSON trong quản trị khi đã đăng nhập. Lần lưu tiếp theo sẽ ghi lên cloud.

## Đồng bộ
- Khách xem dữ liệu công khai từ cùng một hàng dữ liệu.
- Quản trị viên lưu thay đổi lên Supabase.
- Các thiết bị khác tự tải lại tối đa khoảng 20 giây, hoặc khi quay lại tab website.
- Ảnh nên dùng URL công khai; ảnh nhúng quá lớn không phù hợp để lưu trực tiếp trong một hàng JSON.

**Quan trọng:** Không bao giờ đưa service_role key vào HTML/GitHub. Supabase URL và publishable/anon key là thông tin public; RLS giới hạn quyền ghi cho người đã đăng nhập.
