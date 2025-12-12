# TeaShop - Hệ Thống Quản Lý Cửa Hàng Trà Sữa

**TeaShop** là một ứng dụng web toàn diện được xây dựng bằng Java Servlet/JSP, hỗ trợ quy trình bán hàng và quản lý cho cửa hàng trà sữa. Hệ thống bao gồm các phân hệ cho Khách hàng, Nhân viên, Quản trị viên và Shipper.

## Tính Năng Chính

### Khách Hàng (Customer)
*   **Tài khoản:** Đăng ký, Đăng nhập, Quên mật khẩu, Cập nhật thông tin cá nhân.
*   **Mua sắm:** Xem danh sách sản phẩm, Tìm kiếm, Lọc sản phẩm, Xem chi tiết, Thêm vào giỏ hàng.
*   **Thanh toán:**
    *   Thanh toán khi nhận hàng (COD).
    *   Thanh toán online qua **VNPay** (Môi trường Sandbox).
*   **Đơn hàng:** Theo dõi trạng thái đơn hàng, Xem lịch sử mua hàng.
*   **Tương tác:** Gửi phản hồi (Feedback), Xem tin tức (Blog).

### Quản Trị & Nhân Viên (Admin/Staff)
*   **Dashboard:** Xem thống kê doanh thu, đơn hàng, khách hàng qua biểu đồ.
*   **Sản phẩm:** Quản lý danh sách sản phẩm, Danh mục (Category), Topping.
*   **Đơn hàng:** Xử lý đơn hàng (Duyệt, Giao cho shipper, Hoàn thành, Hủy).
*   **Người dùng:** Quản lý danh sách Khách hàng, Nhân viên, Shipper. Phân quyền hệ thống.
*   **Marketing:** Quản lý Slider/Banner trang chủ, Quản lý bài viết Blog, Mã giảm giá (Coupon).

### Giao Hàng (Shipper)
*   Xem danh sách đơn hàng được phân công.
*   Cập nhật trạng thái giao hàng (Đang giao -> Thành công/Thất bại).

## Công Nghệ Sử Dụng

*   **Ngôn ngữ:** Java 23
*   **Web Framework:** Servlet, JSP, JSTL
*   **Database:** SQL Server
*   **Build Tool:** Maven
*   **Thư viện:**
    *   **Lombok:** Giảm thiểu boilerplate code.
    *   **Gson:** Xử lý JSON.
    *   **JavaMail:** Gửi email xác thực và thông báo.
    *   **VNPay SDK:** Tích hợp thanh toán online.
*   **Frontend:** HTML5, CSS3, JavaScript (Bootstrap/Template).

## Cấu Trúc Dự Án

```
TeaShop/
├── src/main/java/
│   ├── controller/     # Xử lý logic nghiệp vụ và điều hướng (80+ controllers)
│   ├── dal/            # Data Access Layer - Tương tác với Database
│   ├── entity/         # Các lớp đối tượng (POJO)
│   └── ...
├── src/main/webapp/
│   ├── view/           # Giao diện JSP
│   ├── assets/         # CSS, JS, Images
│   └── ...
├── Teashop.sql         # Script khởi tạo Database
├── pom.xml             # Quản lý phụ thuộc Maven
└── README.md           # Tài liệu dự án
```

## Cài Đặt & Cấu Hình

### 1. Yêu Cầu Hệ Thống
*   JDK 23 (hoặc tương thích)
*   Apache Tomcat 9/10
*   SQL Server
*   IntelliJ IDEA / Eclipse

### 2. Cài Đặt Database
1.  Mở SQL Server Management Studio.
2.  Chạy file script `Teashop.sql` (nằm trong thư mục gốc) để tạo database và dữ liệu mẫu.

### 3. Cấu Hình Kết Nối
> [!IMPORTANT]
> Bạn cần cập nhật thông tin kết nối trong mã nguồn để ứng dụng hoạt động đúng.

*   **Database:** Mở file `src/main/java/dal/DBContext.java` và cập nhật `user` / `password` của SQL Server:
    ```java
    String url = "jdbc:sqlserver://localhost:1433;databaseName=TeaShop2";
    String user = "YOUR_DB_USERNAME"; // Ví dụ: sa
    String password = "YOUR_DB_PASSWORD";
    ```

*   **Email (Gửi mail xác thực):** Mở file `src/main/java/entity/Email.java` và cập nhật thông tin Gmail (Sử dụng App Password):
    ```java
    final static String from = "YOUR_EMAIL@gmail.com";
    final static String password = "YOUR_APP_PASSWORD";
    ```

*   **VNPay:** Mở file `src/main/java/controller/Config.java` để cập nhật thông tin Merchant nếu cần (Hiện tại đang dùng tài khoản Sandbox mẫu).

### 4. Chạy Ứng Dụng
1.  Import dự án vào IDE dưới dạng **Maven Project**.
2.  Build dự án (`mvn clean install`).
3.  Cấu hình Tomcat Server và deploy artifact `TeaShop:war exploded`.
4.  Truy cập: `http://localhost:8080/TeaShop`

## License
Dự án này được phát triển cho mục đích học tập và tham khảo.
