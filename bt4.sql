drop database if exists ss3_bt4;
create database ss3_bt4;
use ss3_bt4;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

SELECT * FROM ORDERS WHERE Status = 'Completed';
select *from ORDERS;

-- cách 1 hard delete là xóa thẳng tất cả những đơn bị hủy 
delete from ORDERS
where Status="Canceled";

-- cách 2 Soft Delete là lưu cho nó 1 cái trạng thái để khi tìm kiếm ta có thể lọc những vẫn giữ được dữ liệu gốc  
update ORDERS
set IsDeleted=1
where Status ='Canceled';

-- khi truy vấn mà dùng cách 2 
select * from ORDERS
where IsDeleted=0;

