CREATE DATABASE smart_event_management;
USE smart_event_management;

SHOW TABLES;
SELECT * FROM Events;
SELECT * FROM Venues;
SELECT * FROM Organizers;
SELECT * FROM Attendees;
SELECT * FROM Ticket_Bookings;
SELECT * FROM Payments;

---------------------------Create Database & Tables--------------------------------

CREATE TABLE Venues (venue_id INT PRIMARY KEY, venue_name VARCHAR(100), city VARCHAR(50), capacity INT);
CREATE TABLE Organizers (organizer_id INT PRIMARY KEY, organizer_name VARCHAR(100), email VARCHAR(100), phone VARCHAR(15));
CREATE TABLE Events (event_id INT PRIMARY KEY, event_name VARCHAR(100), event_date DATE, venue_id INT, organizer_id INT, ticket_price DECIMAL(10,2), total_seats INT, FOREIGN KEY(venue_id) REFERENCES Venues(venue_id), FOREIGN KEY(organizer_id) REFERENCES Organizers(organizer_id));
CREATE TABLE Attendees (attendee_id INT PRIMARY KEY, attendee_name VARCHAR(100), email VARCHAR(100), phone VARCHAR(15));
CREATE TABLE Ticket_Bookings (ticket_id INT PRIMARY KEY, event_id INT, attendee_id INT, booking_date DATETIME, quantity INT, booking_status VARCHAR(20), UNIQUE(event_id,attendee_id), FOREIGN KEY(event_id) REFERENCES Events(event_id), FOREIGN KEY(attendee_id) REFERENCES Attendees(attendee_id));
CREATE TABLE Payments (payment_id INT PRIMARY KEY, ticket_id INT, payment_date DATETIME, amount DECIMAL(10,2), payment_status VARCHAR(20), FOREIGN KEY(ticket_id) REFERENCES Ticket_Bookings(ticket_id));


--------------------------Insert Data--------------------

INSERT INTO Venues VALUES (1,'Grand Palace','Ahmedabad',1000),(2,'Royal Garden','Surat',800),(3,'City Hall','Vadodara',600),(4,'Green Resort','Rajkot',500),(5,'Open Theater','Ahmedabad',1200);
INSERT INTO Organizers VALUES (1,'Rahul Patel','rahul@gmail.com','9876543210'),(2,'Priya Shah','priya@gmail.com','9876543211'),(3,'Amit Desai','amit@gmail.com','9876543212'),(4,'Neha Mehta','neha@gmail.com','9876543213'),(5,'Karan Joshi','karan@gmail.com','9876543214');
INSERT INTO Events VALUES (1,'Music Festival','2026-12-15',1,1,500,1000),(2,'Tech Conference','2026-12-20',2,2,800,800),(3,'Food Carnival','2026-12-25',3,3,300,600),(4,'Business Summit','2027-01-10',4,4,1000,500),(5,'Dance Competition','2026-12-28',5,5,400,1200),(6,'Art Exhibition','2027-02-15',1,1,250,1000),(7,'Startup Meet','2027-01-20',2,2,600,800),(8,'Digital Expo','2027-03-10',1,1,700,1000),(9,'Developer Meet','2027-04-15',2,1,900,800);
INSERT INTO Attendees VALUES (1,'Vency Patel','vency@gmail.com','9000000001'),(2,'Jiya Shah','jiya@gmail.com','9000000002'),(3,'Dhruvi Desai','dhruvi@gmail.com','9000000003'),(4,'Priya Mehta','priya@gmail.com','9000000004'),(5,'Riya Joshi','riya@gmail.com','9000000005'),(6,'Meet Patel','meet@gmail.com','9000000006'),(7,'Krisha Shah','krisha@gmail.com','9000000007'),(8,'Dev Desai','dev@gmail.com','9000000008'),(9,'Aarav Patel','aarav@gmail.com','9000000009');
INSERT INTO Ticket_Bookings VALUES (1,1,1,NOW()-INTERVAL 2 DAY,2,'Booked'),(2,1,2,NOW()-INTERVAL 1 DAY,1,'Booked'),(3,2,3,NOW()-INTERVAL 3 DAY,2,'Booked'),(4,2,4,NOW()-INTERVAL 8 DAY,1,'Booked'),(5,3,5,NOW()-INTERVAL 5 DAY,3,'Booked'),(6,3,6,NOW()-INTERVAL 2 DAY,1,'Booked'),(7,4,7,NOW()-INTERVAL 10 DAY,2,'Booked'),(8,5,8,NOW()-INTERVAL 1 DAY,1,'Booked'),(9,5,1,NOW()-INTERVAL 4 DAY,2,'Booked');
INSERT INTO Payments VALUES (1,1,NOW(),1000,'Successful'),(2,2,NOW(),500,'Successful'),(3,3,NOW(),1600,'Successful'),(4,4,NOW(),800,'Pending'),(5,5,NOW(),900,'Successful'),(6,6,NOW(),300,'Successful'),(7,7,NOW(),2000,'Refunded'),(8,8,NOW(),400,'Pending'),(9,9,NOW(),800,'Successful');



--------------------------INSERT Records-----------------------------

INSERT INTO Events VALUES (100,'Coding Event','2027-05-10',1,1,500,300);
INSERT INTO Venues VALUES (100,'New Hall','Ahmedabad',300);
INSERT INTO Organizers VALUES (100,'Jay Patel','jay@gmail.com','9000000099');
INSERT INTO Attendees VALUES (100,'Jay Shah','jay@gmail.com','9000000088');
INSERT INTO Ticket_Bookings VALUES (100,100,100,NOW(),2,'Booked');
INSERT INTO Payments VALUES (100,100,NOW(),1000,'Successful');
SELECT * FROM Venues;

SELECT * FROM Events WHERE event_id=100;
SELECT * FROM Venues WHERE venue_id=100;
SELECT * FROM Organizers WHERE organizer_id=100;
SELECT * FROM Attendees WHERE attendee_id=100;
SELECT * FROM Ticket_Bookings WHERE ticket_id=100;
SELECT * FROM Payments WHERE payment_id=100;

---------------------------------Update Records-------------------------------

UPDATE Events SET ticket_price=600 WHERE event_id=1;
UPDATE Venues SET city='Surat' WHERE venue_id=1;
UPDATE Organizers SET organizer_name='Rahul Kumar' WHERE organizer_id=1;
UPDATE Attendees SET attendee_name='Vency Shah' WHERE attendee_id=1;
UPDATE Ticket_Bookings SET booking_status='Cancelled' WHERE ticket_id=8;
UPDATE Payments SET payment_status='Successful' WHERE payment_id=8;
SELECT * FROM Venues;

SELECT * FROM Events WHERE event_id=1;

SELECT * FROM Venues WHERE venue_id=1;

SELECT * FROM Organizers WHERE organizer_id=1;

SELECT * FROM Attendees WHERE attendee_id=1;

SELECT * FROM Ticket_Bookings WHERE ticket_id=8;

SELECT * FROM Payments WHERE payment_id=8;

----------------------------Delete Records------------------------------------------

DELETE FROM Payments WHERE payment_id=100;
DELETE FROM Ticket_Bookings WHERE ticket_id=100;
DELETE FROM Events WHERE event_id=100;
DELETE FROM Attendees WHERE attendee_id=100;
DELETE FROM Organizers WHERE organizer_id=100;
DELETE FROM Venues WHERE venue_id=100;


----------------------------Search Records------------------------------------------------


SELECT * FROM Events WHERE event_id=1;
SELECT * FROM Venues WHERE city='Ahmedabad';
SELECT * FROM Organizers WHERE organizer_id=1;
SELECT * FROM Attendees WHERE attendee_id=1;
SELECT * FROM Ticket_Bookings WHERE booking_status='Booked';
SELECT * FROM Payments WHERE payment_status='Successful';



-----------------------------------SQL Clauses (WHERE, HAVING, LIMIT)-----------------------

SELECT e.event_name,e.event_date,v.city FROM Events e JOIN Venues v ON e.venue_id=v.venue_id WHERE v.city='Ahmedabad' AND e.event_date>=CURDATE();

SELECT e.event_name,SUM(p.amount) AS revenue FROM Events e JOIN Ticket_Bookings t ON e.event_id=t.event_id JOIN Payments p ON t.ticket_id=p.ticket_id WHERE p.payment_status='Successful' GROUP BY e.event_id,e.event_name ORDER BY revenue DESC LIMIT 5;

SELECT a.attendee_name,t.booking_date FROM Attendees a JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id WHERE t.booking_date>=NOW()-INTERVAL 7 DAY;

SELECT event_id,COUNT(*) AS total_bookings FROM Ticket_Bookings GROUP BY event_id HAVING COUNT(*)>1;

---------------------------SQL Operators (AND, OR, NOT)--------------------------------

SELECT e.event_name,e.total_seats-COALESCE(SUM(t.quantity),0) AS available_seats FROM Events e LEFT JOIN Ticket_Bookings t ON e.event_id=t.event_id WHERE MONTH(e.event_date)=12 GROUP BY e.event_id,e.event_name,e.total_seats HAVING available_seats>e.total_seats*0.50;

SELECT DISTINCT a.attendee_name,p.payment_status FROM Attendees a JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id LEFT JOIN Payments p ON t.ticket_id=p.ticket_id WHERE t.booking_status='Booked' OR p.payment_status='Pending';

SELECT e.event_name,e.total_seats,COALESCE(SUM(t.quantity),0) AS booked_seats FROM Events e LEFT JOIN Ticket_Bookings t ON e.event_id=t.event_id GROUP BY e.event_id,e.event_name,e.total_seats HAVING booked_seats<e.total_seats;

-----------------------Sorting & Grouping (ORDER BY, GROUP BY)----------------------------

SELECT * FROM Events ORDER BY event_date ASC;

SELECT e.event_name,COUNT(t.attendee_id) AS total_attendees FROM Events e LEFT JOIN Ticket_Bookings t ON e.event_id=t.event_id GROUP BY e.event_id,e.event_name;

SELECT e.event_name,COALESCE(SUM(CASE WHEN p.payment_status='Successful' THEN p.amount ELSE 0 END),0) AS total_revenue FROM Events e LEFT JOIN Ticket_Bookings t ON e.event_id=t.event_id LEFT JOIN Payments p ON t.ticket_id=p.ticket_id GROUP BY e.event_id,e.event_name;

------------------------------------Aggregate Functions----------------------------

SELECT SUM(amount) AS total_revenue FROM Payments WHERE payment_status='Successful';

SELECT e.event_name,SUM(t.quantity) AS total_attendees FROM Events e JOIN Ticket_Bookings t ON e.event_id=t.event_id GROUP BY e.event_id,e.event_name ORDER BY total_attendees DESC LIMIT 1;

SELECT AVG(ticket_price) AS average_ticket_price FROM Events;

SELECT MAX(ticket_price) AS highest_price,MIN(ticket_price) AS lowest_price,COUNT(*) AS total_events FROM Events;

--------------------------------Primary Key & Foreign Key--------------------------

INSERT INTO Ticket_Bookings VALUES (101,1,1,NOW(),1,'Booked');

SELECT p.payment_id,t.ticket_id,t.event_id,t.attendee_id,p.amount FROM Payments p JOIN Ticket_Bookings t ON p.ticket_id=t.ticket_id;

--------------------------------------JOIN Operations------------------------

SELECT e.event_name,v.venue_name,v.city FROM Events e INNER JOIN Venues v ON e.venue_id=v.venue_id;

SELECT a.attendee_name,t.ticket_id,p.payment_status FROM Attendees a JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id LEFT JOIN Payments p ON t.ticket_id=p.ticket_id WHERE p.payment_status IS NULL OR p.payment_status='Pending';

SELECT e.event_name,t.ticket_id FROM Ticket_Bookings t RIGHT JOIN Events e ON t.event_id=e.event_id WHERE t.ticket_id IS NULL;

SELECT a.attendee_id,a.attendee_name,t.ticket_id FROM Attendees a LEFT JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id UNION SELECT a.attendee_id,a.attendee_name,t.ticket_id FROM Attendees a RIGHT JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id;

SELECT a.attendee_id,a.attendee_name FROM Attendees a LEFT JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id WHERE t.ticket_id IS NULL;

------------------------------Subqueries--------------------------

SELECT e.event_name,SUM(p.amount) AS revenue FROM Events e JOIN Ticket_Bookings t ON e.event_id=t.event_id JOIN Payments p ON t.ticket_id=p.ticket_id WHERE p.payment_status='Successful' GROUP BY e.event_id,e.event_name HAVING SUM(p.amount)>(SELECT AVG(rev) FROM (SELECT SUM(p2.amount) AS rev FROM Ticket_Bookings t2 JOIN Payments p2 ON t2.ticket_id=p2.ticket_id WHERE p2.payment_status='Successful' GROUP BY t2.event_id) AS x);

SELECT a.attendee_name,COUNT(DISTINCT t.event_id) AS total_events FROM Attendees a JOIN Ticket_Bookings t ON a.attendee_id=t.attendee_id GROUP BY a.attendee_id,a.attendee_name HAVING COUNT(DISTINCT t.event_id)>1;

SELECT o.organizer_name,COUNT(e.event_id) AS total_events FROM Organizers o JOIN Events e ON o.organizer_id=e.organizer_id GROUP BY o.organizer_id,o.organizer_name HAVING COUNT(e.event_id)>3;

-----------------------------------Date & Time Functions------------------------------

SELECT event_name,MONTH(event_date) AS event_month FROM Events;

SELECT event_name,DATEDIFF(event_date,CURDATE()) AS remaining_days FROM Events WHERE event_date>=CURDATE();

SELECT payment_id,DATE_FORMAT(payment_date,'%Y-%m-%d %H:%i:%s') AS formatted_date FROM Payments;

-------------------------------String Manipulation Functions---------------------

SELECT UPPER(organizer_name) FROM Organizers;

SELECT TRIM(attendee_name) FROM Attendees;

SELECT REPLACE(email,'@gmail.com','@example.com') AS updated_email FROM Attendees;

SELECT LOWER(email) FROM Attendees;

SELECT event_name,LENGTH(event_name) AS name_length FROM Events;







