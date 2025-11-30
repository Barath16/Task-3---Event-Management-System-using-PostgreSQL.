CREATE DATABASE EventsManagement;


-- Create Events table
CREATE TABLE Events (
    Event_Id SERIAL PRIMARY KEY,
    Event_Name TEXT NOT NULL,
    Event_Date DATE NOT NULL,
    Event_Location TEXT,
    Event_Description TEXT
);



-- Create Attendees table
CREATE TABLE Attendees (
    Attendee_Id SERIAL PRIMARY KEY,
    Attendee_Name TEXT NOT NULL,
    Attendee_Phone TEXT,
    Attendee_Email TEXT,
    Attendee_City TEXT
);



-- Create Registrations table
CREATE TABLE Registrations (
    Registration_Id SERIAL PRIMARY KEY,
    Event_Id INTEGER,
    Attendee_Id INTEGER,
    Registration_Date DATE,
    Registration_Amount NUMERIC,

    FOREIGN KEY (Event_Id) REFERENCES Events(Event_Id),
    FOREIGN KEY (Attendee_Id) REFERENCES Attendees(Attendee_Id)
);



-- 2. INSERT SAMPLE DATA
-- Sample Events
INSERT INTO Events (Event_Name, Event_Date, Event_Location, Event_Description) VALUES
('Tech Conference 2025', '2025-12-10', 'Mumbai', 'Technology and Innovation Conference'),
('Music Festival', '2025-11-05', 'Delhi', 'Annual Music and Arts Festival'),
('Startup Summit', '2025-12-20', 'Bangalore', 'Entrepreneurship and Startup Conference');



-- Sample Attendees
INSERT INTO Attendees (Attendee_Name, Attendee_Phone, Attendee_Email, Attendee_City) VALUES
('Aarav Sharma', '9876543210', 'aarav@gmail.com', 'Mumbai'),
('Priya Sharma', '9876501223', 'priya@gmail.com', 'Chennai'),
('Rohan Mehta', '9123456789', 'rohan@gmail.com', 'Delhi');




-- Sample Registrations
INSERT INTO Registrations (Event_Id, Attendee_Id, Registration_Date, Registration_Amount) VALUES
(1, 1, '2025-10-01', 500),
(1, 2, '2025-10-03', 500),
(2, 3, '2025-09-20', 300);



-- 3. MANAGE EVENT DETAILS
-- a) Insert a new event
INSERT INTO Events (Event_Name, Event_Date, Event_Location, Event_Description)
VALUES ('AI Workshop', '2025-12-15', 'Hyderabad', 'Hands-on workshop on Artificial Intelligence');

-- b) Update an event's information (Example: Change location of Event_Id = 2)
UPDATE Events
SET Event_Location = 'Gurgaon'
WHERE Event_Id = 2;

-- c) Delete an event (Example: Delete Event_Id = 3)
DELETE FROM Events
WHERE Event_Id = 3;



-- 4. MANAGE ATTENDEES & EVENT REGISTRATIONS
-- a) Insert a new attendee
INSERT INTO Attendees (Attendee_Name, Attendee_Phone, Attendee_Email, Attendee_City)
VALUES ('Karan Patel', '9000000001', 'karan@example.com', 'Pune');

-- b) Registering an attendee for an event
INSERT INTO Registrations (Event_Id, Attendee_Id, Registration_Date, Registration_Amount)
VALUES (2, 4, '2025-10-15', 300);



-- 5. EVENT INFORMATION & STATISTICS QUERIES
-- Retrieve all events
SELECT * FROM Events;

-- Retrieve attendee list for a specific event (Example: Event_Id = 1)
SELECT 
    e.Event_Name,
    a.Attendee_Name,
    a.Attendee_Email,
    r.Registration_Date
FROM Registrations r
JOIN Events e ON r.Event_Id = e.Event_Id
JOIN Attendees a ON r.Attendee_Id = a.Attendee_Id
WHERE e.Event_Id = 1;

-- Count total attendees per event
SELECT 
    e.Event_Name,
    COUNT(r.Attendee_Id) AS Total_Attendees
FROM Events e
LEFT JOIN Registrations r ON e.Event_Id = r.Event_Id
GROUP BY e.Event_Name
ORDER BY Total_Attendees DESC;

-- Calculate total revenue per event
SELECT 
    e.Event_Name,
    SUM(r.Registration_Amount) AS Total_Revenue
FROM Events e
LEFT JOIN Registrations r ON e.Event_Id = r.Event_Id
GROUP BY e.Event_Name;

-- List of all registrations with event and attendee details
SELECT 
    r.Registration_Id,
    e.Event_Name,
    a.Attendee_Name,
    r.Registration_Date,
    r.Registration_Amount
FROM Registrations r
JOIN Events e ON r.Event_Id = e.Event_Id
JOIN Attendees a ON r.Attendee_Id = a.Attendee_Id
ORDER BY r.Registration_Id;
