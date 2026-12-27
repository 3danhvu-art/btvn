# Bài Tập Về Nhà – Buổi 2: Flutter Layout & UI Design

## Thông tin sinh viên

| Thông tin | Chi tiết |
| :--- | :--- |
| **Họ và tên** | *(Cập nhật họ và tên sinh viên)* |
| **Mã sinh viên** | *(Cập nhật mã sinh viên)* |
| **Lớp** | *(Cập nhật lớp học phần)* |
| **Môn học** | Lập trình Mobile với Flutter |
| **Buổi học** | Buổi 2 – Flutter Layout & UI Design |

---

## Cấu trúc thư mục

```text
btvn/
├── bai01_employee_card/       # Bài 1: Thẻ thông tin nhân viên điện tử
├── bai02_hotel_booking/       # Bài 2: Đặt phòng khách sạn
├── bai03_coffee_ordering/     # Bài 3: Đặt đồ uống Coffee House
├── bai04_finance_dashboard/   # Bài 4: Quản lý tài chính cá nhân
├── bai05_ecommerce_home/      # Bài 5: Trang chủ thương mại điện tử TechStore
├── screenshots/
│   ├── bai01.png
│   ├── bai02.png
│   ├── bai03.png
│   ├── bai04.png
│   └── bai05.png
└── README.md
```

---

## Danh sách bài tập đã hoàn thành

| STT | Bài tập | Thư mục dự án | Trạng thái | Điểm tối đa |
| :-: | :--- | :--- | :-: | :-: |
| 1 | Thiết kế thẻ thông tin nhân viên – **Employee Card** | [`bai01_employee_card/`](./bai01_employee_card) | Hoàn thành (gồm nâng cao) | 1.0 |
| 2 | Xây dựng giao diện đặt phòng khách sạn – **Hotel Booking** | [`bai02_hotel_booking/`](./bai02_hotel_booking) | Hoàn thành (gồm nâng cao) | 1.5 |
| 3 | Xây dựng giao diện đặt đồ uống – **Coffee Ordering** | [`bai03_coffee_ordering/`](./bai03_coffee_ordering) | Hoàn thành | 2.0 |
| 4 | Xây dựng giao diện quản lý tài chính cá nhân – **Finance Dashboard** | [`bai04_finance_dashboard/`](./bai04_finance_dashboard) | Hoàn thành | 2.5 |
| 5 | Xây dựng trang chủ thương mại điện tử – **E-Commerce Home** | [`bai05_ecommerce_home/`](./bai05_ecommerce_home) | Hoàn thành (gồm nâng cao) | 3.0 |

---

## Chi tiết từng bài tập & Ảnh chụp giao diện

### Bài 1. Employee Card (`bai01_employee_card`)
- **Widget sử dụng**: `Scaffold`, `AppBar`, `SafeArea`, `SingleChildScrollView`, `Container`, `BoxDecoration`, `LinearGradient`, `BoxShadow`, `Stack`, `Positioned`, `Row`, `Column`, `Padding`, `CircleAvatar`, `ClipRRect`, `Image.asset`, `Divider`.
- **Chức năng**:
  - Hiển thị thẻ nhân viên điện tử `ABC TECHNOLOGY` với đầu thẻ `LinearGradient`, logo công ty, ảnh đại diện tròn, thông tin nhân viên (`Nguyễn Văn Minh` – `Flutter Developer`, `NV001`, `Engineering`, `minh@abc.com`, `0987654321`) và trạng thái màu xanh lá `Đang làm việc`.
  - Nút **Liên hệ nhân viên** hiển thị `SnackBar` chứa số điện thoại.

<img src="./screenshots/bai01.png" alt="Bài 1 - Employee Card" width="320" />

---

### Bài 2. Hotel Booking (`bai02_hotel_booking`)
- **Widget sử dụng**: `Stack`, `Positioned`, `ClipRRect`, `Image.asset`, `Row`, `Column`, `Expanded`, `SingleChildScrollView`, `StatefulWidget`.
- **Chức năng**:
  - Hiển thị thông tin phòng `Deluxe King Room` (`Hà Nội, Việt Nam`, `35m²`, đánh giá `4.9/5`, 4 tiện nghi chia đều bằng `Expanded`).
  - Nhãn giảm giá `-25%` và nút yêu thích đổi trạng thái đặt trên ảnh bằng `Stack` + `Positioned`.
  - Tăng/giảm số đêm từ `1` đến `30`, tự động tính tổng tiền và **giảm thêm 10%** khi đặt từ `5` đêm trở lên.
  - Nhấn **Đặt phòng ngay** hiển thị `SnackBar` tóm tắt số đêm và tổng tiền.

<img src="./screenshots/bai02.png" alt="Bài 2 - Hotel Booking" width="320" />

---

### Bài 3. Coffee Ordering (`bai03_coffee_ordering`)
- **Widget sử dụng**: `Row`, `Column`, `Expanded`, `GestureDetector`, `Checkbox`, `Container`, `BoxDecoration`, `SingleChildScrollView`, `StatefulWidget`.
- **Chức năng**:
  - Giao diện phong cách quán cà phê với sản phẩm `Caramel Macchiato`.
  - Chọn kích thước `S` (`35.000 đ`), `M` (`45.000 đ`, mặc định), `L` (`55.000 đ`) chia đều bằng `Row` + `Expanded`, đổi màu nền cho Size đang chọn.
  - Chọn nhiều topping (`Trân châu +5.000 đ`, `Kem cheese +10.000 đ`, `Thêm shot Espresso +15.000 đ`).
  - Tăng/giảm số lượng từ `1` đến `10`, tự động tính tổng thanh toán theo công thức `(sizePrice + toppingPrice) * quantity` và thông báo `SnackBar` khi thêm vào đơn hàng.

<img src="./screenshots/bai03.png" alt="Bài 3 - Coffee Ordering" width="320" />

---

### Bài 4. Finance Dashboard (`bai04_finance_dashboard`)
- **Widget sử dụng**: `SafeArea`, `SingleChildScrollView`, `CircleAvatar`, `Container`, `LinearGradient`, `BorderRadius`, `Row`, `Column`, `Expanded`, `Spacer`, `StatefulWidget`.
- **Chức năng**:
  - Hiển thị lời chào người dùng (`Nguyễn Văn An`) và thẻ số dư với `LinearGradient`, tổng thu nhập (`15.000.000 đ`), tổng chi tiêu (`6.500.000 đ`) và tổng số dư (`8.500.000 đ`).
  - Ẩn/hiện tổng số dư trực tiếp trên thẻ.
  - Hai nút kích thước bằng nhau: **Thêm thu** (`+500.000 đ`) và **Thêm chi** (`+200.000 đ`), tự động kiểm tra không cho phép chi vượt số dư hiện tại.
  - Biểu đồ thanh tỷ lệ chi tiêu (`Ăn uống 40%`, `Mua sắm 30%`, `Di chuyển 20%`, `Khác 10%`), danh sách 3 giao dịch gần đây và nút **Reset dữ liệu**.

<img src="./screenshots/bai04.png" alt="Bài 4 - Finance Dashboard" width="320" />

---

### Bài 5. E-Commerce Home (`bai05_ecommerce_home`)
- **Widget sử dụng**: `Scaffold`, `AppBar`, `Stack`, `Positioned`, `SafeArea`, `SingleChildScrollView`, `Container`, `LinearGradient`, `Row`, `Column`, `Expanded`, `LayoutBuilder`, `BottomNavigationBar`, `StatefulWidget`.
- **Chức năng**:
  - Header `TechStore.` kèm icon thông báo và icon giỏ hàng có badge đếm số lượng (`Stack` + `Positioned`).
  - Thanh tìm kiếm bo góc, banner quảng cáo `LinearGradient` với nút **Mua ngay** hiển thị `SnackBar` khuyến mãi.
  - 4 danh mục sản phẩm (`Điện thoại`, `Laptop`, `Tai nghe`, `Đồng hồ`) hỗ trợ lọc sản phẩm theo danh mục đang chọn và nút `Xem tất cả`.
  - 4 thẻ sản phẩm tách thành widget tái sử dụng (`ProductCard`) với phần trăm giảm giá tính tự động (`-13%`, `-11%`, `-25%`, `-25%`), nút yêu thích (kèm bộ đếm tổng sản phẩm yêu thích) và nút thêm vào giỏ hàng.
  - **Responsive bằng `LayoutBuilder`**: `< 360px` hiển thị 1 cột, `360–599px` hiển thị 2 cột, `>= 600px` hiển thị 4 cột.

<img src="./screenshots/bai05.png" alt="Bài 5 - E-Commerce Home" width="320" />

---

## Hướng dẫn chạy dự án

Mỗi bài tập là một dự án Flutter độc lập. Để chạy một bài tập bất kỳ:

```bash
cd bai01_employee_card
flutter pub get
flutter run
```

Chạy kiểm tra phân tích tĩnh và widget test:

```bash
flutter analyze
flutter test
```
