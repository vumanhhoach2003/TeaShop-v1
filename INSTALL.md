# HƯỚNG DẪN CÀI ĐẶT VÀ CHẠY DỰ ÁN TEASHOP

## Yêu cầu hệ thống
- JDK 17 trở lên
- Maven
- SQL Server
- IDE: IntelliJ IDEA hoặc Eclipse
- Server: Tomcat 10

## Các bước cài đặt

### 1. Clone mã nguồn
```sh
git clone <link-repo>
```

### 2. Khởi tạo cơ sở dữ liệu
- Mở SQL Server Management Studio
- Chạy file `Teashop.sql` để tạo các bảng và dữ liệu mẫu

### 3. Cấu hình kết nối database
- Vào các file DAO trong thư mục `src/main/java/dal/`
- Sửa thông tin kết nối (username, password, url) cho phù hợp với SQL Server của bạn

### 4. Build dự án
```sh
mvn clean install
```

### 5. Deploy lên server
- Copy file WAR từ thư mục `target/TeaShop.war` vào thư mục `webapps` của Tomcat hoặc deploy trực tiếp trên Glassfish
- Khởi động server

### 6. Truy cập ứng dụng
- Mở trình duyệt và truy cập: `http://localhost:8080/TeaShop`

## Một số lỗi thường gặp
- Lỗi kết nối database: Kiểm tra lại thông tin kết nối và trạng thái SQL Server
- Lỗi port: Đảm bảo port 8080 chưa bị ứng dụng khác chiếm dụng
- Lỗi build: Kiểm tra phiên bản JDK và Maven
