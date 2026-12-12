create table farmer (
    farmer_id int primary key,
    firstname varchar(15) not null,
    lastname varchar(15) not null,
    city varchar(20),
    pincode int check(pincode > 99999 and pincode < 1000000));

select * from farmer;

insert into farmer values(1, 'Areeb','Ansari','Kolkata',700016);
insert into farmer values(2, 'Ravi','Kishan','Lucknow',401901);
insert into farmer values(3, 'Ramlal','Singh','Palanpur',403852);
insert into farmer values(4, 'Arav','Agharia','Panji',401452);
insert into farmer values(5, 'Ravish','Pawar','Murbad',421601);
insert into farmer values(6, 'Aryan','Pansari','Bhavnagar',403868);

alter table farmer add column experience int;

create or replace view experienced_farmers as 
select farmer_id,firstname,lastname,city 
from farmer 
where pincode>403000 and pincode<500000;

select * from experienced_farmers;

update farmer set city='Kolkata' where lastname='Singh';

insert into farmer values(7, 'Hasan','Shah','Jaipur',504450);
insert into experienced_farmers values (11,'Fabbo','Sharma','Chennai');

select * from farmer;

create or replace view mixview as 
select firstname,city,plot_size
from farmer,plot 
where plot_size>=500;

select * from mixview;

update plot set plot_size=600.00 where plot_size=500.00;

insert into mixview values(12,'Faireeb','Fanwar','Goa');



update farmer set experience = experience + (experience*0.3);

update farmer set firstname ='Sahil' where farmer_id between 1 and 3;
update farmer set city = 'Mumbai' where firstname like 'A%';

update farmer set city

select firstname from farmer where city='Mumbai';
select firstname from farmer where pincode>=400000;

select firstname from farmer where farmer_id = (select farmer_id from plot where plot_id=3);

select longitude from plot where plot_size >= (select avg(plot_size) from plot);

select longitude from plot where plot_size = (select max(plot_size) from plot);

select city from farmer where farmer_id = (select plot_id from plot where plot_size=400);


select f.firstname,p.plot_size from farmer f full join plot p on f.farmer_id = p.plot_id;

select f.firstname,p.plot_size from farmer f inner join plot p on f.farmer_id = p.plot_id order by firstname;

select f.firstname,p.plot_size from farmer f left join  plot p on f.farmer_id = p.plot_id order by firstname;

select f.firstname,p.plot_size from farmer f right join  plot p on f.farmer_id = p.plot_id order by plot_size;

select f.firstname,p.plot_size from farmer f right join  plot p on f.farmer_id = p.plot_id where plot_size>=200;

select f.firstname,p.plot_size from farmer f left join  plot p on f.farmer_id = p.plot_id where firstname like 'A%';



select sum(pincode) from farmer;
select avg(pincode) from farmer;
select count(pincode) from farmer;
select min(pincode) from farmer;

select max(pincode),city from farmer group by city;
select max(pincode),city from farmer group by city having max(pincode)>500000;
select avg(pincode),city from farmer group by city;
select min(pipn)



select pname from project where start_date <=2026-10-09

create table plot (
    plot_id int primary key,
    plot_size decimal(10,2) check(plot_size > 0.0),
    longitude decimal(10,6) not null,
    latitude decimal(10,6) not null,
    farmer_id int,
    foreign key (farmer_id) references farmer(farmer_id));

select * from plot;

create table soil (
    soil_id int primary key,
    ph_value decimal(4,2) check(ph_value >= 0.0 and ph_value <= 14.0),
    soil_moisture decimal(4,2) not null,
    fertility_level varchar(15),
    n_content decimal(10,2) check(n_content > 0.0),
    p_content decimal(10,2) check(p_content > 0.0),
    k_content decimal(10,2) check(k_content > 0.0),
    plot_id int,
    foreign key (plot_id) references plot(plot_id));

select * from soil;

create table crop (
    crop_id int primary key,
    crop_name varchar(25) unique,
    expected_yield decimal(10,2) check(expected_yield >= 0.0),
    water_level decimal(5,2) check(water_level >= 0.0 and water_level <= 100.0),
    duration int not null);

select * from crop;

create table sensor (
    sensor_id int primary key,
    sensor_type varchar(20),
    status varchar(20) not null,
    reading decimal(10,2),
    plot_id int,
    foreign key (plot_id) references plot(plot_id));

select * from sensor;

create table weather_forecast (
    forecast_id int primary key,
    windspeed decimal(5,2) check(windspeed > 0.0),
    humidity decimal(5,2) not null,
    rainfall decimal(7,2) check(rainfall > 0.0 and rainfall < 200.0),
    min_temp decimal(5,2) check(min_temp > 5.0),
    max_temp decimal(5,2) check(max_temp < 50.0),
    crop_id int,
    foreign key (crop_id) references crop(crop_id));

select * from weather_forecast;

create table sensor_history (
    sensor_id int,
    foreign key (sensor_id) references sensor(sensor_id),
    unit int check(unit > 0) not null,
    measured_value decimal(10,2) not null);

select * from sensor_history;

create table fertilizer (
    fertilizer_id int primary key,
    fertilizer_type varchar(20) unique,
    quantity decimal(10,2) check(quantity > 0.0),
    price int not null,
    soil_id int,
    foreign key (soil_id) references soil(soil_id));

select * from fertilizer;

create table organic (
    fertilizer_id int,
    foreign key (fertilizer_id) references fertilizer(fertilizer_id),
    fcontent int not null);

select * from organic;

create table inorganic (
    fertilizer_id int,
    foreign key (fertilizer_id) references fertilizer(fertilizer_id),
    quantity int not null);

select * from inorganic;

create table expenses (
    fertilizer_id int,
    foreign key (fertilizer_id) references fertilizer(fertilizer_id),
    mode_of_payment int not null,
    water_expense int not null,
    fertilizer_expense int not null);

select * from expenses;

create table f_contact (
    farmer_id int,
    foreign key (farmer_id) references farmer(farmer_id),
    contact int not null);

select * from f_contact;

create table grows (
    plot_id int,
    foreign key (plot_id) references plot(plot_id),
    crop_id int,
    foreign key (crop_id) references crop(crop_id),
    total_area decimal(10,2) not null);

select * from grows;



create table students(student_id serial primary key,
					  name varchar(100),
					  course varchar(100),
					  marks int,
					  status varchar(20) default 'active');

insert into students (name, course, marks) values 
('Arav', 'Mathematics', 90),
('Hasan', 'English', 95),
('Aryan', 'Science', 88),
('Faizaan', 'History', 85),
('Rahul', 'Physics', 80),
('Faireeb', 'Chemistry', 70),
('Sahil', 'CS', 99),
('Prachi', 'Biology', 60),
('Sarah', 'DSA', 65),
('Gaurav','Mechanics',76)


CREATE TABLE student_update_log (
    log_id SERIAL PRIMARY KEY,
    student_id INT,
    student_name VARCHAR(100),
    old_marks INT,
    new_marks INT,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * from students;

CREATE TABLE inset_log_table(
    log_id SERIAL PRIMARY KEY,
    student_id INT,
    student_name VARCHAR(100),
    new_marks INT,
    new_status VARCHAR(20),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE OR REPLACE FUNCTION fn_log_insert_table()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO insert_log_table(student_id, student_name, new_marks, new_status)
    VALUES (NEW.student_id,NEW.name, NEW.marks, NEW.status);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;




CREATE OR REPLACE FUNCTION fn_log_table()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO stud_log_table (student_id, student_name, old_marks, new_marks, old_status, new_status)
    VALUES (OLD.student_id, OLD.name, OLD.marks, NEW.marks, OLD.status, NEW.status);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

drop trigger fn_log_table on students;

CREATE TRIGGER trg_insert_update_log
AFTER insert ON students
FOR EACH ROW
EXECUTE FUNCTION fn_log_insert_table();

insert into students(name,course,marks) values('Aditya','Marathi',84);

UPDATE students SET marks = 60 WHERE name = 'Sarah';
update students set marks = 50 where name ='Gaurav';

SELECT * FROM student_update_log;
