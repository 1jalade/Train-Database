CREATE DATABASE IF NOT EXISTS DB_trains1;
USE DB_trains1;

CREATE TABLE trains1 (
    Train_ID INT AUTO_INCREMENT PRIMARY KEY,
    trainline VARCHAR(30),
    departure VARCHAR(30),
    destination VARCHAR(30),
    timetaken DECIMAL(3) NOT NULL
);

-- Insert train data
INSERT INTO trains1 (trainline, departure, destination, timetaken)
VALUES
('U2','Feldmoching','Messestadt Ost', 41),
('U3', 'Moosach', 'Fürstenried-West', 39),
('U4', 'Arabellapark', 'Theresienwiesse', 13);

SELECT * FROM trains1;

CREATE TABLE delays1 (
    Delay_ID INT AUTO_INCREMENT PRIMARY KEY,
    Train_ID INT NOT NULL,
    Delay_reason VARCHAR(50),
    Date DATETIME NOT NULL,
    Priority DECIMAL(2),
    FOREIGN KEY (Train_ID) REFERENCES trains1(Train_ID)
);

-- Insert delay data
INSERT INTO delays1 (Train_ID, Delay_reason, Date, Priority)
VALUES
(1, 'Train congestion', '2025-10-29 10:00:00', 2),
(1, 'Train congestion', '2025-10-29 10:32:21', 2),
(2, 'Security risk, police in surrounding area', '2025-10-29 11:50:03', 1),
(3, 'Passenger congestion/Mass crowding', '2025-10-29 13:05:00', 3),
(2, 'Security risk, police in surrounding area', '2025-10-29 13:07:06', 1),
(3, 'Train congestion', '2025-10-29 15:55:04', 2),
(1, 'Infrastructure project/Maintenance', '2025-10-29 18:00:57', 4),
(2, 'Train congestion', '2025-10-29 21:39:03', 2),
(3, 'Passenger congestion/Mass crowding', '2025-10-29 22:50:05', 3),
(3, 'Passenger congestion/Mass crowding', '2025-10-29 23:03:06', 3);

SELECT * FROM delays1;

CREATE TABLE complaints1 (
    Complaint_ID INT AUTO_INCREMENT PRIMARY KEY,
    Train_ID INT NOT NULL,
    Complaint_Description VARCHAR(100),
    Date DATETIME NOT NULL,
    Value DECIMAL(4),
    FOREIGN KEY (Train_ID) REFERENCES trains1(Train_ID)
);

-- Insert complaint data
INSERT INTO complaints1 (Train_ID, Complaint_Description, Date, Value)
VALUES
(1, 'Antisocial behaviour', '2025-10-29 09:00:00', 13),
(2, 'Service Delays/Disruption', '2025-10-29 11:00:00', 3),
(2, 'Ticketing Issues', '2025-10-29 13:00:00', 2),
(1, 'Antisocial behaviour', '2025-10-29 15:00:00', 46),
(3, 'Lost property', '2025-10-29 17:00:00', 5),
(2, 'Service Delays/Disruption', '2025-10-29 19:00:00', 0),
(1, 'Antisocial behaviour', '2025-10-29 21:00:00', 125);

SELECT * FROM complaints1;

SELECT 
    t.trainline,
    d.Delay_reason,
    d.Date AS Delay_Date,
    c.Complaint_Description,
    c.Date AS Complaint_Date
FROM trains1 t
LEFT JOIN delays1 d ON t.Train_ID = d.Train_ID
LEFT JOIN complaints1 c ON t.Train_ID = c.Train_ID
WHERE t.trainline IN ('U3', 'U4');
