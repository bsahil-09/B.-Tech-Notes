create table farmer (
    farmer_id int primary key,
    firstname varchar(15) not null,
    lastname varchar(15) not null,
    city varchar(20),
    pincode int check(pincode > 99999 and pincode < 1000000));

select * from farmer;

select * from farmer2;

insert into farmer values(1, 'Areeb','Ansari','Kolkata',700016);
insert into farmer values(2, 'Ravi','Kishan','Lucknow',401901);
insert into farmer values(3, 'Ramlal','Singh','Palanpur',403852);
insert into farmer values(4, 'Arav','Agharia','Panji',401452);
insert into farmer values(5, 'Ravish','Pawar','Murbad',421601);
insert into farmer values(6, 'Aryan','Pansari','Bhavnagar',403868);

alter table farmer add column experience int;
alter table farmer rename to farmer2;
alter table farmer2 rename firstname to fname;
truncate farmer2;

update farmer2 set fname='Ravinder' where farmer_id=3;

update farmer2 set fname='Raju' where farmer_id not in (3,4);
update farmer2 set fname='Areeb' where farmer_id in (3,4);

update farmer2 set experience=2 where farmer_id in(1,2,3,4,5,6);


create table plot (
    plot_id int primary key,
    plot_size decimal(10,2) check(plot_size > 0.0),
    longitude decimal(10,6) not null,
    latitude decimal(10,6) not null,
    farmer_id int,
    foreign key (farmer_id) references farmer2(farmer_id));

select * from plot;

insert into plot values(1, 200.6,237.618,727.218,2);
insert into plot values(2,400,342.432,343.343,3);

insert into plot (plot_id,plot_size,longitude,latitude,farmer_id)
		values(3, 500,679.23,876.23,4),(4,700,567.435,243.35,5);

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

drop table inorganic;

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


