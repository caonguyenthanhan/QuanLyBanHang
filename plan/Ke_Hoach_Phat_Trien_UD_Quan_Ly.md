# **KẾ HOẠCH PHÁT TRIỂN ỨNG DỤNG QUẢN LÝ BÁN HÀNG**

**Nền tảng:** Windows Desktop (C\# WinForms hoặc Java Swing tùy chọn, bài tập gốc là C\#).

**Kiến trúc:** Cấu trúc 3 lớp / MVC (Model \- View \- Controller).

## **GIAI ĐOẠN 1: PHÂN TÍCH VÀ THIẾT KẾ CƠ SỞ DỮ LIỆU (Database)**

Dựa vào sơ đồ Database trong hình số 3, hệ thống sử dụng SQL Server với tên DB là QuanLyBanHang.

**1\. Các bảng (Tables) cần tạo:**

* **ThanhPho:** ThanhPho (PK), TenThanhPho.  
* **KhachHang:** MaKH (PK), TenCty, DiaChi, ThanhPho (FK), DienThoai.  
* **NhanVien:** MaNV (PK), Ho, Ten, Nu (Bit/Boolean), NgayNV, DiaChi, DienThoai, Hinh.  
* **SanPham:** MaSP (PK), TenSP, DonViTinh, DonGia, Hinh.  
* **HoaDon:** MaHD (PK), MaKH (FK), MaNV (FK), NgayLapHD, NgayNhanHang.  
* **ChiTietHoaDon:** MaHD (PK/FK), MaSP (PK/FK), SoLuong.

**2\. Công việc cần làm:**

* Viết script SQL để tạo DataBase, tạo Table và thiết lập Khóa chính (PK), Khóa ngoại (FK).  
* Thêm một số dữ liệu mẫu (Mock data) vào SQL Server để test.

## **GIAI ĐOẠN 2: THIẾT LẬP KIẾN TRÚC MVC CHO DỰ ÁN**

Để tránh việc code "tất cả trong một file" (Spaghetti code), ta chia project thành các thư mục tương ứng với mô hình MVC được học trong tài liệu Word:

* 📁 **Models (Dữ liệu & Logic nghiệp vụ)**  
  * Entities/: Chứa các class phản ánh DB (ví dụ: KhachHang.cs, SanPham.cs).  
  * DAL/ (Data Access Layer): Chứa các class kết nối và thao tác SQL (Ví dụ: KhachHangDAO.cs chứa hàm thêm, sửa, xóa).  
* 📁 **Views (Giao diện hiển thị)**  
  * frmLogin: Màn hình đăng nhập.  
  * frmMain: Màn hình chính chứa Menu.  
  * frmKhachHang, frmSanPham: Các form quản lý danh mục.  
* 📁 **Controllers (Điều hướng & Xử lý)**  
  * LoginController: Lắng nghe nút Đăng nhập, gọi Model kiểm tra DB, trả kết quả về View.  
  * KhachHangController: Xử lý logic khi người dùng bấm Thêm/Sửa/Xóa khách hàng.

## **GIAI ĐOẠN 3: LẬP TRÌNH CÁC TÍNH NĂNG CỐT LÕI (Dựa theo đề bài)**

### **Bước 3.1: Xây dựng màn hình Đăng nhập (Form2 \- frmLogin)**

* **Thiết kế View:** Tạo 2 TextBox (txtUser, txtPass), 2 Button (btnDangNhap, btnThoat). Thiết lập PasswordChar cho txtPass là \*.  
* **Xử lý Controller (Theo đúng yêu cầu hình 1):**  
  * Nút Đăng nhập: Kiểm tra cứng (Hardcode) txtUser \== "teonv" và txtPass \== "123".  
  * Nếu đúng: this.Close() (Đóng form login) hoặc Ẩn form login và gọi frmMain.Show().  
  * Nếu sai: Hiển thị MessageBox.Show("Không đúng tên người dùng / mật khẩu \!\!\!") và focus lại txtUser.  
  * Nút Thoát: Dùng MessageBox dạng Yes/No. Nếu Yes gọi Application.Exit().

### **Bước 3.2: Xây dựng màn hình Chính (Form1 \- frmMain)**

* **Thiết kế View (Theo hình 2 & 4):**  
  * Sử dụng control MenuStrip để tạo thanh Menu ở trên cùng.  
  * Sử dụng các Label font chữ to, in đậm, màu đỏ/đen để thiết kế phần text "TRUNG TÂM MẠNG MÁY TÍNH NHẤT NGHỆ" và "QUẢN LÝ BÁN HÀNG".  
  * Phần dưới cùng (Footer) tạo các Label nhỏ ghi "Người thực hiện", "Lớp".  
* **Thiết lập Menu (Theo hình 2):**  
  * **Hệ thống:** Cấu hình hệ thống, Quản lý người dùng, Đăng nhập, Đổi mật khẩu, Thoát.  
  * **Xem Danh mục:** Thành phố, Khách hàng, Nhân viên, Sản phẩm, Hóa đơn, Chi tiết Hóa đơn.  
  * **Quản lý danh mục đơn:** (Tương tự mục xem nhưng dùng để Thêm/Sửa/Xóa).  
  * **Quản lý danh mục theo nhóm:** Khách hàng theo Thành phố, Hóa đơn theo Khách hàng...  
  * **Giúp đỡ:** Hướng dẫn sử dụng, Tác giả.

## **GIAI ĐOẠN 4: PHÁT TRIỂN CÁC MODULE QUẢN LÝ (CRUD)**

Dựa vào các menu ở Giai đoạn 3, tiến hành làm các Form Quản lý. Chuẩn hóa quy trình làm 1 form (Ví dụ: Form Quản lý Sản Phẩm):

1. **Model:** Viết hàm GetAllSanPham(), AddSanPham(), UpdateSanPham(), DeleteSanPham() thao tác với SQL.  
2. **View (frmSanPham):** Thiết kế GridView (Bảng) để hiện danh sách. Các TextBox để nhập liệu (Mã SP, Tên SP, Đơn giá...). Các nút Thêm, Lưu, Xóa, Bỏ qua.  
3. **Controller:** Lắng nghe sự kiện click từ View, lấy dữ liệu từ TextBox truyền xuống Model, sau đó lấy kết quả từ Model cập nhật lại DataGridView.

*Tiếp tục áp dụng quy trình này cho: Khách Hàng, Nhân Viên, Hóa Đơn...*

## **GIAI ĐOẠN 5: NÂNG CẤP VÀ HOÀN THIỆN (Tham khảo chuẩn phần mềm thực tế)**

Nếu bạn muốn ứng dụng của mình đẹp và chuyên nghiệp như trang web **thuanvietsoft.com** mà bạn tham khảo, hãy lưu ý các điểm sau để nâng cấp sau khi hoàn thành bài tập cơ bản:

1. **Nâng cấp giao diện (UI/UX):**  
   * Giao diện WinForms mặc định khá cũ. Bạn nên tìm hiểu cài đặt thư viện **DevExpress** hoặc **Guna UI** (cho C\#) để có giao diện phẳng, hiện đại, bo góc, có dashboard thống kê biểu đồ.  
   * Chuyển frmMain thành dạng MDI Form (Multiple Document Interface) hoặc dùng TabControl để mở các chức năng dưới dạng các Tab (như trình duyệt web), thay vì mở ra hàng loạt cửa sổ trôi nổi.  
2. **Nâng cấp Đăng nhập (Security):**  
   * Không hardcode teonv/123. Tạo bảng Users trong database. Mã hóa mật khẩu (MD5 hoặc BCrypt) trước khi lưu.  
3. **Xử lý nghiệp vụ phức tạp:**  
   * Form Hóa Đơn: Cần thiết kế dạng Master-Detail (Bên trên chọn khách hàng, bên dưới là lưới nhập nhiều sản phẩm cùng lúc tính ra tổng tiền).  
   * In ấn: Tích hợp thư viện in Report (như Crystal Report, Microsoft RDLC, hoặc xuất ra Excel) để in hóa đơn bán hàng.