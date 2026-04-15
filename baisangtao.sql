create database sangtao;
use sangtao;
create table customers (
    customerid int auto_increment primary key,
    fullname varchar(50) not null,
    age smallint check (age > 0)
);
create table ewallet (
    walletid int auto_increment primary key,
    customerid int unique,
    amount decimal(10,2) check (amount >= 0),
    foreign key (customerid) references customers(customerid)
);
create table transactions (
    transid int auto_increment primary key,
    walletid int not null,
    transtype varchar(20) not null,
    amount decimal(10,2) not null,
    created_at date default (current_date),
    foreign key (walletid) references ewallet(walletid)
);
/* vấn đề 1: số tiền không được nhỏ hơn 0
vấn đề 2: mỗi khách hàng chỉ có 1 ví
primary key: walletid transid
foreign key: ewallet liên kết customers transactions liên kết ewallet
not null: các cột quan trọng không được để trống
unique: customerid là duy nhất (1 khách hàng = 1 ví)
check: số tiền phải >= 0
default: tự động lấy ngày hiện tại cho created_at */