create table Pharmacy_Inventory (
	ID int primary key auto_increment ,
    Drug_Name varchar(100),
	Production_batch varchar(100),
	Expiry_Date date ,
    Pharmacy_Inventory_count int  
);
insert into Pharmacy_Inventory (Drug_Name, Production_batch, Expiry_Date, Pharmacy_Inventory_count) 
value 
('Paracetamol', 'LOT123', '2026-12-01', 100),
('Amoxicillin', 'LOT456', '2025-05-20', 50),
('Vitamin C', 'LOT789', '2027-01-15', 200);

-- đánh index đơn độc 
create index index_Drug_Name on Pharmacy_Inventory(Drug_Name);
create index index_Expiry_Date on Pharmacy_Inventory(Expiry_Date);

-- 1 Composite Index trên cả 2 cột
create index index_name_expiry on Pharmacy_Inventory(Drug_Name,Expiry_Date);

explain select *
from Pharmacy_Inventory
where Drug_Name = 'Paracetamol' and Expiry_Date = '2026-12-01';

/*
Giải thích hiện tượng Index bị "vô hiệu hóa" khi sử dụng LIKE '%keyword%'.
- nếu chỉ tìm chữ cái đầu thì index tìm được , còn nếu thì chữ cái ở giữa hay chữ cái ở cuối , index vẫn phải đọc hết , vì vậy nên bị vô hiệu
hóa
- Cách khắc phục :
+ Cách 1
-- Tạo Full-text Index
ALTER TABLE Pharmacy_Inventory ADD FULLTEXT(Drug_Name);
-- Sử dụng câu lệnh tìm kiếm chuyên dụng
SELECT * FROM Pharmacy_Inventory 
WHERE MATCH(Drug_Name) AGAINST('Paracetamol' IN NATURAL LANGUAGE MODE);
+ Cách 2 
-- Bắt người dùng hoặc hệ thống chỉ bắt đầu tìm bằng chữ cái đầu 
*/