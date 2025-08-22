create database project;
use project;

create table users(
user_id int primary key,
user_name varchar(50),
role varchar(10)
);

create table agents(
agent_id int primary key,
user_id int, foreign key (user_id) references users(user_id),
name varchar(50),
phone_no int
);

alter table agents
modify phone_no varchar(12);

create table clients(
client_id int primary key,
user_id int, foreign key(user_id) references users(user_id),
name varchar(50),
phone_no int 
);

alter table clients
modify phone_no varchar(12);

create table properties(
property_id int primary key,
address varchar(100),
city varchar(20),
price int,
status varchar(20),
agent_id int, foreign key(agent_id) references agents(agent_id)
);

create table property_owner(
owner_id int primary key,
name varchar(50),
contact int  
);

alter table property_owner modify contact varchar(12);

create table ownership(
ownership_id int primary key,
owner_id int, foreign key(owner_id) references property_owner(owner_id),
property_id int, foreign key(property_id) references properties(property_id)
);

create table transactions(
    transaction_id int primary key,
    property_id int,
    client_id int,
    agent_id int,
    transaction_type varchar(10),
    date date,
    amount int,
    foreign key(property_id) references properties(property_id),
    foreign key(client_id) references clients(client_id),
    foreign key(agent_id) references agents(agent_id)
);


create table appointments(
    appointment_id int primary key,
    property_id int,
    client_id int,
    agent_id int,
    appointment_date date,
    status varchar(20),
    foreign key(property_id) references properties(property_id),
    foreign key(client_id) references clients(client_id),
    foreign key(agent_id) references agents(agent_id)
);


create table payments(
    payment_id int primary key,
    transaction_id int,
    amount_paid int,
    payment_date date,
    payment_method varchar(20),
    foreign key(transaction_id) references transactions(transaction_id)
);

insert into users values
(1, 'Ravi Kumar', 'agent'),
(2, 'Priya Singh', 'agent'),
(3, 'Anand Raj', 'agent'),
(4, 'Meena Iyer', 'agent'),
(5, 'Vijay Sharma', 'agent'),
(6, 'Lakshmi Devi', 'client'),
(7, 'Suresh Babu', 'client'),
(8, 'Anjali Menon', 'client'),
(9, 'Rahul Nair', 'client'),
(10, 'Kavitha Das', 'client'),
(11, 'Ramesh Kumar', 'client'),
(12, 'Neha Gupta', 'client'),
(13, 'Arun Prasad', 'client'),
(14, 'Deepa S', 'client'),
(15, 'Sanjay Rao', 'client'),
(16, 'Monika Jain', 'client'),
(17, 'Karthik V', 'client'),
(18, 'Swathi R', 'client'),
(19, 'Bala Murugan', 'client'),
(20, 'Geetha L', 'client');




insert into agents values
(1, 1, 'Ravi Kumar', '9876543210'),
(2, 2, 'Priya Singh', '9876543211'),
(3, 3, 'Anand Raj', '9876543212'),
(4, 4, 'Meena Iyer', '9876543213'),
(5, 5, 'Vijay Sharma', '9876543214'),
(6, 1, 'Ravi Kumar', '9876543215'),
(7, 2, 'Priya Singh', '9876543216'),
(8, 3, 'Anand Raj', '9876543217'),
(9, 4, 'Meena Iyer', '9876543218'),
(10, 5, 'Vijay Sharma', '9876543219'),
(11, 1, 'Ravi Kumar', '9876543220'),
(12, 2, 'Priya Singh', '9876543221'),
(13, 3, 'Anand Raj', '9876543222'),
(14, 4, 'Meena Iyer', '9876543223'),
(15, 5, 'Vijay Sharma', '9876543224'),
(16, 1, 'Ravi Kumar', '9876543225'),
(17, 2, 'Priya Singh', '9876543226'),
(18, 3, 'Anand Raj', '9876543227'),
(19, 4, 'Meena Iyer', '9876543228'),
(20, 5, 'Vijay Sharma', '9876543229');


insert into clients values
(1, 6, 'Lakshmi Devi', 9000010001),
(2, 7, 'Suresh Babu', 9000010002),
(3, 8, 'Anjali Menon', 9000010003),
(4, 9, 'Rahul Nair', 9000010004),
(5, 10, 'Kavitha Das', 9000010005),
(6, 11, 'Ramesh Kumar', 9000010006),
(7, 12, 'Neha Gupta', 9000010007),
(8, 13, 'Arun Prasad', 9000010008),
(9, 14, 'Deepa S', 9000010009),
(10, 15, 'Sanjay Rao', 9000010010),
(11, 16, 'Monika Jain', 9000010011),
(12, 17, 'Karthik V', 9000010012),
(13, 18, 'Swathi R', 9000010013),
(14, 19, 'Bala Murugan', 9000010014),
(15, 20, 'Geetha L', 9000010015),
(16, 6, 'Lakshmi Devi', 9000010016),
(17, 7, 'Suresh Babu', 9000010017),
(18, 8, 'Anjali Menon', 9000010018),
(19, 9, 'Rahul Nair', 9000010019),
(20, 10, 'Kavitha Das', 9000010020);


insert into properties values
(1, '12 Anna Salai', 'Chennai', 7500000, 'available', 1),
(2, '45 Mount Road', 'Chennai', 6000000, 'sold', 2),
(3, '78 Velachery Main Road', 'Chennai', 5500000, 'available', 3),
(4, '34 OMR Road', 'Chennai', 8000000, 'rented', 4),
(5, '23 T Nagar', 'Chennai', 7200000, 'available', 5),
(6, '67 Adyar', 'Chennai', 9000000, 'available', 6),
(7, '90 Mylapore', 'Chennai', 6500000, 'sold', 7),
(8, '11 ECR Road', 'Chennai', 12000000, 'available', 8),
(9, '4 Nungambakkam', 'Chennai', 7800000, 'rented', 9),
(10, '25 Guindy', 'Chennai', 5000000, 'available', 10),
(11, '14 Kodambakkam', 'Chennai', 6400000, 'sold', 11),
(12, '39 Besant Nagar', 'Chennai', 11000000, 'available', 12),
(13, '56 Perungudi', 'Chennai', 7000000, 'available', 13),
(14, '21 Saidapet', 'Chennai', 4500000, 'rented', 14),
(15, '30 Porur', 'Chennai', 6800000, 'available', 15),
(16, '87 Pallavaram', 'Chennai', 5600000, 'sold', 16),
(17, '9 Chromepet', 'Chennai', 5200000, 'available', 17),
(18, '5 Thiruvanmiyur', 'Chennai', 9500000, 'available', 18),
(19, '42 Sholinganallur', 'Chennai', 8600000, 'sold', 19),
(20, '19 Madipakkam', 'Chennai', 4800000, 'available', 20);


insert into property_owner values
(1, 'Sivakumar', 9444440001),
(2, 'Manohar', 9444440002),
(3, 'Ramesh', 9444440003),
(4, 'Sankar', 9444440004),
(5, 'Baskar', 9444440005),
(6, 'Prabhu', 9444440006),
(7, 'Selvi', 9444440007),
(8, 'Nirmala', 9444440008),
(9, 'Anand', 9444440009),
(10, 'Rajan', 9444440010),
(11, 'Kala', 9444440011),
(12, 'Saravanan', 9444440012),
(13, 'Vasanth', 9444440013),
(14, 'Usha', 9444440014),
(15, 'Prem', 9444440015),
(16, 'Muthu', 9444440016),
(17, 'Kumar', 9444440017),
(18, 'Jaya', 9444440018),
(19, 'Arun', 9444440019),
(20, 'Viji', 9444440020);


insert into ownership values
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15),
(16, 16, 16),
(17, 17, 17),
(18, 18, 18),
(19, 19, 19),
(20, 20, 20);

insert into transactions values
(1, 1, 1, 1, 'sale', '2024-01-10', 7500000),
(2, 2, 2, 2, 'sale', '2024-02-12', 6000000),
(3, 3, 3, 3, 'rent', '2024-03-05', 200000),
(4, 4, 4, 4, 'rent', '2024-03-20', 250000),
(5, 5, 5, 5, 'sale', '2024-04-15', 7200000),
(6, 6, 6, 6, 'sale', '2024-05-02', 9000000),
(7, 7, 7, 7, 'sale', '2024-06-10', 6500000),
(8, 8, 8, 8, 'sale', '2024-06-25', 12000000),
(9, 9, 9, 9, 'rent', '2024-07-12', 300000),
(10, 10, 10, 10, 'sale', '2024-08-05', 5000000),
(11, 11, 11, 11, 'sale', '2024-08-20', 6400000),
(12, 12, 12, 12, 'sale', '2024-09-01', 11000000),
(13, 13, 13, 13, 'sale', '2024-09-15', 7000000),
(14, 14, 14, 14, 'rent', '2024-10-01', 180000),
(15, 15, 15, 15, 'sale', '2024-10-20', 6800000),
(16, 16, 16, 16, 'sale', '2024-11-02', 5600000),
(17, 17, 17, 17, 'sale', '2024-11-18', 5200000),
(18, 18, 18, 18, 'sale', '2024-12-05', 9500000),
(19, 19, 19, 19, 'sale', '2024-12-20', 8600000),
(20, 20, 20, 20, 'sale', '2025-01-05', 4800000);


insert into appointments values
(1, 1, 1, 1, '2024-01-05', 'done'),
(2, 2, 2, 2, '2024-02-01', 'done'),
(3, 3, 3, 3, '2024-02-25', 'done'),
(4, 4, 4, 4, '2024-03-10', 'done'),
(5, 5, 5, 5, '2024-04-01', 'done'),
(6, 6, 6, 6, '2024-04-25', 'done'),
(7, 7, 7, 7, '2024-05-10', 'done'),
(8, 8, 8, 8, '2024-06-01', 'done'),
(9, 9, 9, 9, '2024-06-15', 'done'),
(10, 10, 10, 10, '2024-07-01', 'done'),
(11, 11, 11, 11, '2024-07-20', 'done'),
(12, 12, 12, 12, '2024-08-01', 'done'),
(13, 13, 13, 13, '2024-08-15', 'done'),
(14, 14, 14, 14, '2024-09-01', 'done'),
(15, 15, 15, 15, '2024-09-20', 'done'),
(16, 16, 16, 16, '2024-10-01', 'done'),
(17, 17, 17, 17, '2024-10-15', 'done'),
(18, 18, 18, 18, '2024-11-01', 'done'),
(19, 19, 19, 19, '2024-11-15', 'done'),
(20, 20, 20, 20, '2024-12-01', 'done');

insert into payments values
(1, 1, 7500000, '2024-01-15', 'cash'),
(2, 2, 6000000, '2024-02-20', 'bank transfer'),
(3, 3, 200000, '2024-03-08', 'cash'),
(4, 4, 250000, '2024-03-25', 'cash'),
(5, 5, 7200000, '2024-04-20', 'cheque'),
(6, 6, 9000000, '2024-05-10', 'bank transfer'),
(7, 7, 6500000, '2024-06-15', 'cash'),
(8, 8, 12000000, '2024-06-28', 'bank transfer'),
(9, 9, 300000, '2024-07-15', 'cash'),
(10, 10, 5000000, '2024-08-10', 'cheque'),
(11, 11, 6400000, '2024-08-25', 'cash'),
(12, 12, 11000000, '2024-09-05', 'bank transfer'),
(13, 13, 7000000, '2024-09-20', 'cash'),
(14, 14, 180000, '2024-10-05', 'cash'),
(15, 15, 6800000, '2024-10-25', 'bank transfer'),
(16, 16, 5600000, '2024-11-05', 'cash'),
(17, 17, 5200000, '2024-11-20', 'bank transfer'),
(18, 18, 9500000, '2024-12-10', 'cash'),
(19, 19, 8600000, '2024-12-25', 'bank transfer'),
(20, 20, 4800000, '2025-01-10', 'cash');

-- scenerio -1
select agent_id, name, phone_no from agents 
order by name;

-- scenerio -2
select * from properties where city = 'chennai' and status = 'available';

-- scenerio -3
select client_id, name from clients where name like 's%';


-- scenerio -4
select* from transactions where transaction_type = 'sale';


-- scenerio -5
select agent_id, count(property_id) from properties
group by agent_id;

 
 -- scenerio -6
 select*from appointments where appointment_date > curdate();
 
 
 -- scenerio -7
select max(price) as highest_price
from properties;


 -- scenerio -8
 select agent_id, sum(amount) as total_amount
 from transactions
 group by agent_id;
 
  -- scenerio -9
select distinct a.client_id, a.name, a.phone_no
from clients as a
inner join transactions as b on a.client_id = b.client_id;


  -- scenerio -10
select agent_id, count(appointment_id) as appointments from appointments
group by agent_id;

  -- scenerio -11
select * from payments where payment_method = 'online';

  -- scenerio -12
select avg(price) as avg_price
from properties
where city = 'chennai';


  -- scenerio -13
  select a.property_id, a.address, a.city, c.name 
  from properties as a
  inner join ownership as b on a.property_id = b.property_id
  inner join property_owner as c on b.owner_id = c.owner_id;
  
  
    -- scenerio -14
select * from transactions where amount > 5000000;

    -- scenerio -15
    select agent_id, count(amount) from transactions 
    group by agent_id 
    having count(amount)>2;


    -- scenerio -16
    select a.client_id, b.name, a.appointment_date, a.status 
    from appointments as a
    inner join clients as b on a.client_id = b.client_id
    where a.status = 'pending';
  
  
      -- scenerio -17
select payment_method, sum(amount_paid) as total_amount from payments
group by payment_method;


-- scenerio -18
select property_id, address, city, price from properties 
order by price desc
limit 3;


-- scenerio -19
select a.agent_id, a.name from agents as a
left join properties as b on a.agent_id = b.agent_id
where b.agent_id is null;

-- scenerio -20
select agent_id, count(distinct client_id) as client_count
from transactions
group by agent_id;








