create database ss10_b2_db;
use ss10_b2_db;

create table patients (
    patient_id int auto_increment primary key,
    full_name varchar(100),
    age int,
    phone varchar(20),
    address varchar(255)
);

-- Tạo script giả lập: Tạo bảng Patients và viết một Procedure để chèn 5000 dòng dữ liệu mẫu.
delimiter //
create procedure seedpatientsdata()
begin
    declare i int default 1;
    while i <= 5000 do
        insert into patients (full_name, age, phone, address)
        values (
            concat('patient ', i),
            floor(rand() * 90) + 1,
            concat('09', floor(rand() * 100000000)),
            'address test'
        );
        set i = i + 1;
    end while;
end //
delimiter ;

call seedpatientsdata();

-- Đo lường tốc độ truy vấn: Thực hiện câu lệnh SELECT tìm kiếm theo Phone trước và sau khi đánh Index. 
-- Sử dụng EXPLAIN để phân tích cách Database vận hành

-- trước index
select * from patients where phone = '0912345678';
explain select * from patients where phone = '0912345678';
-- type all

-- Đo lường tốc độ ghi: Viết script thực hiện INSERT 1.000 dòng liên tục khi bảng có Index và khi không có Index để so sánh thời gian thực thi.
delimiter //
create procedure testinsertspeed()
begin
    declare i int default 1;
    while i <= 1000 do
        insert into patients (full_name, age, phone, address)
        values ('new patient', 30, '0911111111', 'test speed');
        set i = i + 1;
    end while;
end //
delimiter ;

call testinsertspeed();

create index idx_phone on patients(phone);
-- sau index
select * from patients where phone = '0912345678';
explain select * from patients where phone = '0912345678';
-- type ref

-- tốc độ ghi khi có index
call testinsertspeed();
