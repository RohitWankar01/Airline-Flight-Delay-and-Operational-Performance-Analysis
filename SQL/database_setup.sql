use airline_analytics;

-- create Airlines table 
create table airlines (
    airline_id INT PRIMARY KEY AUTO_INCREMENT,
    airline_name VARCHAR(100) NOT NULL,
    airline_code VARCHAR(5) UNIQUE NOT NULL,
    country VARCHAR(50),
    airline_type VARCHAR(30),
    founded_year INT,
    operating_region VARCHAR(30)
);
insert into airlines
(airline_name, airline_code, country, airline_type, founded_year, operating_region)
values
('IndiGo', '6E', 'India', 'Low Cost', 2006, 'Both'),
('Air India', 'AI', 'India', 'Full Service', 1932, 'Both'),
('SpiceJet', 'SG', 'India', 'Low Cost', 2005, 'Both'),
('Akasa Air', 'QP', 'India', 'Low Cost', 2021, 'Both'),
('Air India Express', 'IX', 'India', 'Low Cost', 2005, 'Both'),
('Alliance Air', '9I', 'India', 'Regional', 1996, 'Domestic'),
('Emirates', 'EK', 'UAE', 'Full Service', 1985, 'International'),
('Etihad Airways', 'EY', 'UAE', 'Full Service', 2003, 'International'),
('Qatar Airways', 'QR', 'Qatar', 'Full Service', 1993, 'International'),
('Singapore Airlines', 'SQ', 'Singapore', 'Full Service', 1947, 'International'),
('British Airways', 'BA', 'United Kingdom', 'Full Service', 1974, 'Both'),
('Lufthansa', 'LH', 'Germany', 'Full Service', 1953, 'Both'),
('Air France', 'AF', 'France', 'Full Service', 1933, 'Both'),
('Thai Airways', 'TG', 'Thailand', 'Full Service', 1960, 'Both'),
('Malaysia Airlines', 'MH', 'Malaysia', 'Full Service', 1947, 'Both');

select * from airlines;
select count(*) from airlines;
DESC airlines;



-- creating Airport table 
create table airports (
    airport_id INT PRIMARY KEY AUTO_INCREMENT,
    airport_name VARCHAR(150) NOT NULL,
    airport_code VARCHAR(5) UNIQUE NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    airport_type VARCHAR(30)
);
insert into airports
(airport_name, airport_code, city, state, country, airport_type)
values
('Indira Gandhi International Airport', 'DEL', 'Delhi', 'Delhi', 'India', 'International'),
('Chhatrapati Shivaji Maharaj International Airport', 'BOM', 'Mumbai', 'Maharashtra', 'India', 'International'),
('Kempegowda International Airport', 'BLR', 'Bengaluru', 'Karnataka', 'India', 'International'),
('Chennai International Airport', 'MAA', 'Chennai', 'Tamil Nadu', 'India', 'International'),
('Rajiv Gandhi International Airport', 'HYD', 'Hyderabad', 'Telangana', 'India', 'International'),
('Netaji Subhas Chandra Bose International Airport', 'CCU', 'Kolkata', 'West Bengal', 'India', 'International'),
('Pune Airport', 'PNQ', 'Pune', 'Maharashtra', 'India', 'International'),
('Dr. Babasaheb Ambedkar International Airport', 'NAG', 'Nagpur', 'Maharashtra', 'India', 'International'),
('Sardar Vallabhbhai Patel International Airport', 'AMD', 'Ahmedabad', 'Gujarat', 'India', 'International'),
('Cochin International Airport', 'COK', 'Kochi', 'Kerala', 'India', 'International'),
('Jaipur International Airport', 'JAI', 'Jaipur', 'Rajasthan', 'India', 'International'),
('Raja Bhoj Airport', 'BHO', 'Bhopal', 'Madhya Pradesh', 'India', 'Domestic'),
('Shirdi Airport', 'SAG', 'Shirdi', 'Maharashtra', 'India', 'Domestic'),
('Jabalpur Airport', 'JLR', 'Jabalpur', 'Madhya Pradesh', 'India', 'Domestic'),
('Gorakhpur Airport', 'GOP', 'Gorakhpur', 'Uttar Pradesh', 'India', 'Domestic'),
('Dubai International Airport', 'DXB', 'Dubai', 'Dubai', 'UAE', 'International'),
('Zayed International Airport', 'AUH', 'Abu Dhabi', 'Abu Dhabi', 'UAE', 'International'),
('Hamad International Airport', 'DOH', 'Doha', 'Doha', 'Qatar', 'International'),
('Changi Airport', 'SIN', 'Singapore', 'Singapore', 'Singapore', 'International'),
('Heathrow Airport', 'LHR', 'London', 'England', 'United Kingdom', 'International'),
('Frankfurt Airport', 'FRA', 'Frankfurt', 'Hesse', 'Germany', 'International'),
('Charles de Gaulle Airport', 'CDG', 'Paris', 'Ile-de-France', 'France', 'International'),
('Suvarnabhumi Airport', 'BKK', 'Bangkok', 'Samut Prakan', 'Thailand', 'International'),
('Kuala Lumpur International Airport', 'KUL', 'Sepang', 'Selangor', 'Malaysia', 'International'),
('John F Kennedy International Airport', 'JFK', 'New York', 'New York', 'USA', 'International');
select * from airports;
select count(*) from airports;
desc airports;

-- creating flights table 
create table flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(10) NOT NULL,
    airline_id INT NOT NULL,
    origin_airport INT NOT NULL,
    destination_airport INT NOT NULL,
    flight_date DATE,
    scheduled_departure TIME,
    actual_departure TIME,
    departure_delay INT,
    arrival_delay INT,
    distance INT,
    total_seats INT,
    passengers INT,
    ticket_price DECIMAL(10,2),
    flight_status VARCHAR(20),
    delay_reason VARCHAR(50),

    FOREIGN KEY (airline_id)
    REFERENCES airlines(airline_id),

    FOREIGN KEY (origin_airport)
    REFERENCES airports(airport_id),

    FOREIGN KEY (destination_airport)
    REFERENCES airports(airport_id)
);
INSERT INTO flights
(flight_number, airline_id, origin_airport,
destination_airport, flight_date, scheduled_departure,
actual_departure, departure_delay, arrival_delay,
distance, total_seats, passengers, ticket_price,
flight_status, delay_reason)
VALUES
('6E101',1,1,2,'2026-01-01','06:00','06:15',15,10,1148,180,165,4500,'Completed','Operational'),
('6E102',1,2,3,'2026-01-02','08:00','08:00',0,0,842,180,172,3800,'Completed',NULL),
('AI201',2,1,20,'2026-01-03','10:00','10:45',45,50,6730,300,280,45000,'Completed','Weather'),
('SG301',3,7,1,'2026-01-04','09:00','09:30',30,25,1157,189,150,4200,'Completed','Technical'),
('QP401',4,2,5,'2026-01-05','07:00','07:10',10,5,623,189,170,3500,'Completed','Operational'),
('IX501',5,10,16,'2026-01-06','11:00','11:20',20,15,2785,186,175,15000,'Completed','Air Traffic'),
('9I601',6,12,1,'2026-01-07','12:00','12:00',0,0,590,70,62,3200,'Completed',NULL),
('EK701',7,16,2,'2026-01-08','14:00','14:05',5,0,1925,350,330,25000,'Completed','Operational'),
('EY801',8,17,1,'2026-01-09','15:00','15:40',40,35,2280,280,250,24000,'Completed','Weather'),
('QR901',9,18,3,'2026-01-10','16:00','16:10',10,5,3050,300,285,28000,'Completed','Air Traffic'),

('SQ101',10,19,4,'2026-01-11','08:00','08:00',0,-5,2920,280,260,22000,'Completed',NULL),
('BA201',11,20,2,'2026-01-12','10:00','10:30',30,40,7200,300,275,48000,'Completed','Weather'),
('LH301',12,21,1,'2026-01-13','11:00','11:15',15,10,6120,290,270,42000,'Completed','Operational'),
('AF401',13,22,2,'2026-01-14','12:00','12:50',50,55,7000,300,280,46000,'Completed','Technical'),
('TG501',14,23,6,'2026-01-15','13:00','13:00',0,0,1640,250,230,18000,'Completed',NULL),
('MH601',15,24,4,'2026-01-16','14:00','14:25',25,20,2630,180,165,17000,'Completed','Air Traffic'),
('6E103',1,7,3,'2026-01-17','07:00','07:05',5,0,735,180,160,3600,'Completed','Operational'),
('AI202',2,2,25,'2026-01-18','09:00','09:20',20,30,12530,340,315,65000,'Completed','Air Traffic'),
('SG302',3,1,8,'2026-01-19','10:00',NULL,NULL,NULL,855,189,0,4000,'Cancelled','Technical'),
('QP402',4,3,9,'2026-01-20','11:00','11:15',15,10,1235,189,175,4800,'Completed','Operational'),

('IX502',5,2,17,'2026-01-21','12:00','12:10',10,5,1970,186,170,14000,'Completed','Air Traffic'),
('9I602',6,14,1,'2026-01-22','13:00','13:35',35,30,660,70,55,3500,'Completed','Weather'),
('EK702',7,2,16,'2026-01-23','14:00','14:00',0,-10,1925,350,340,26000,'Completed',NULL),
('EY802',8,2,17,'2026-01-24','15:00','15:20',20,15,1970,280,265,23000,'Completed','Operational'),
('QR902',9,1,18,'2026-01-25','16:00','16:00',0,0,2550,300,290,27000,'Completed',NULL),
('SQ102',10,3,19,'2026-02-01','06:00','06:10',10,5,3180,280,270,24000,'Completed','Air Traffic'),
('BA202',11,1,20,'2026-02-02','07:00','07:45',45,50,6730,300,280,47000,'Completed','Weather'),
('LH302',12,2,21,'2026-02-03','08:00','08:05',5,0,6570,290,275,43000,'Completed','Operational'),
('AF402',13,1,22,'2026-02-04','09:00',NULL,NULL,NULL,6580,300,0,44000,'Cancelled','Weather'),
('TG502',14,1,23,'2026-02-05','10:00','10:15',15,10,2920,250,220,20000,'Completed','Air Traffic'),

('MH602',15,2,24,'2026-02-06','11:00','11:30',30,25,3620,180,160,19000,'Completed','Technical'),
('6E104',1,1,6,'2026-02-07','12:00','12:00',0,0,1310,180,175,5200,'Completed',NULL),
('AI203',2,2,1,'2026-02-08','13:00','13:20',20,15,1148,180,165,5500,'Completed','Operational'),
('SG303',3,2,7,'2026-02-09','14:00','15:15',75,80,125,189,145,2500,'Completed','Technical'),
('QP403',4,5,2,'2026-02-10','15:00','15:00',0,-5,623,189,180,3700,'Completed',NULL),
('IX503',5,4,16,'2026-02-11','16:00','16:40',40,35,2940,186,172,16000,'Completed','Weather'),
('9I603',6,15,1,'2026-02-12','07:00',NULL,NULL,NULL,650,70,0,3000,'Cancelled','Operational'),
('EK703',7,16,3,'2026-02-13','08:00','08:10',10,5,2700,350,325,28000,'Completed','Air Traffic'),
('EY803',8,17,5,'2026-02-14','09:00','09:00',0,0,2600,280,255,25000,'Completed',NULL),
('QR903',9,18,2,'2026-02-15','10:00','10:15',15,10,2300,300,280,29000,'Completed','Operational'),

('SQ103',10,19,2,'2026-02-16','11:00','11:05',5,0,3920,280,275,26000,'Completed','Air Traffic'),
('BA203',11,20,1,'2026-02-17','12:00','13:10',70,75,6730,300,285,49000,'Completed','Weather'),
('LH303',12,21,3,'2026-02-18','13:00','13:00',0,-10,7400,290,280,45000,'Completed',NULL),
('AF403',13,22,1,'2026-02-19','14:00','14:20',20,15,6580,300,290,47000,'Completed','Operational'),
('TG503',14,23,3,'2026-02-20','15:00','15:30',30,25,2500,250,235,21000,'Completed','Air Traffic'),
('MH603',15,24,5,'2026-02-21','16:00','16:00',0,0,3000,180,170,18000,'Completed',NULL),
('6E105',1,2,13,'2026-02-22','07:00','07:15',15,10,185,180,150,2800,'Completed','Operational'),
('AI204',2,1,2,'2026-02-23','08:00','08:00',0,-5,1148,180,175,5800,'Completed',NULL),
('SG304',3,1,11,'2026-02-24','09:00',NULL,NULL,NULL,230,189,0,2800,'Cancelled','Technical'),
('QP404',4,2,3,'2026-02-25','10:00','10:25',25,20,842,189,178,4100,'Completed','Air Traffic');

select * from flights;
select count(*) from flights;
desc flights;

-- DATA VALIDATION
-- a. Check flight status
SELECT flight_status, COUNT(*) AS total_flights
FROM flights
GROUP BY flight_status;
-- b.check invalid passenger count
SELECT *
FROM flights
WHERE passengers > total_seats
OR passengers < 0;

-- c. Check invalid flight routes
SELECT *
FROM flights
WHERE origin_airport = destination_airport;