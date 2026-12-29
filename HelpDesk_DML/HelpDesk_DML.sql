USE HelpDesk


INSERT INTO ROLE (role_name, description)
VALUES
('Admin', 'System Administrator'),
('Manager', 'Department Manager'),
('Technician', 'IT Technician'),
('Requester', 'Support Requester');

select * from ROLE;




INSERT INTO DEPARTMENT(department_name, location)
VALUES ('IT', 'Building A'),('Finance', 'Building B'),
('HR', 'Building C');

SELECT * FROM DEPARTMENT;




INSERT INTO USERS
(role_id, department_id, first_name,
 last_name, email, password_hash, phone, is_active)
VALUES
( 2, 1, 'Ana', 'Smith', 'ana@example.com','DemoHash1', '90000001', 1),
( 3, 1, 'Ben', 'John', 'ben@example.com','DemoHash2', '90000002', 1),
(4, 2, 'Cara', 'Ali', 'cara@example.com','DemoHash3', '90000003', 1);

SELECT * FROM USERS;


SET IDENTITY_INSERT TEAM ON;

INSERT INTO TEAM
(team_id, department_id, team_name, description)
VALUES(10, 1, 'Network', 'Network Support Team'),
(11, 1, 'Applications', 'Application Support Team');

SET IDENTITY_INSERT TEAM OFF;

SELECT * FROM TEAM;


INSERT INTO TEAM_MEMBER
(team_id, user_id, team_role, joined_at, is_active)
VALUES(10, 2, 'Lead', GETDATE(), 1),
(11, 1, 'Member', GETDATE(), 1);

SELECT * FROM TEAM_MEMBER;


SET IDENTITY_INSERT ASSET ON;

INSERT INTO ASSET
(asset_id, asset_tag, asset_type, serial_number,model, status, assigned_to, purchased_at)
VALUES(200, 'LAP-01', 'Laptop', 'SN001','Dell Latitude', 'Active', 3, '2025-01-10'),
(201, 'MON-02', 'Monitor', 'SN002','HP Monitor', 'Active', NULL, '2025-02-15');

SET IDENTITY_INSERT ASSET OFF;

SELECT * FROM ASSET;


SET IDENTITY_INSERT TICKET ON;

INSERT INTO TICKET
(ticket_id, ticket_number, requester_id, team_id,asset_id, title, description, category, priority,status, created_at, updated_at, closed_at)
VALUES(300, 'INC-100', 3, 10, 200,'Network Issue', 'Cannot connect to network','Network', 'High', 'Open',SYSDATETIME(), SYSDATETIME(), NULL),
(301, 'REQ-101', 1, 11, NULL,'Software Request', 'Install new software','Software', 'Low', 'Closed',SYSDATETIME(), SYSDATETIME(), SYSDATETIME());

SET IDENTITY_INSERT TICKET OFF;

SELECT * FROM TICKET;


SET IDENTITY_INSERT TICKET_SLA ON;

INSERT INTO TICKET_SLA(sla_id, ticket_id, target_response_min,target_resolution_min, first_response_at,resolved_at, breached)
VALUES(400, 300, 60, 480, NULL, NULL, 0),
(401, 301, 120, 1440,SYSDATETIME(), SYSDATETIME(), 0);

SET IDENTITY_INSERT TICKET_SLA OFF;

SELECT * FROM TICKET_SLA;



SET IDENTITY_INSERT TICKET_COMMENT ON;

INSERT INTO TICKET_COMMENT(comment_id, ticket_id, user_id, content,is_internal, created_at, updated_at)
VALUES(1, 300, 2, 'Investigating network issue.',1, SYSDATETIME(), SYSDATETIME()),
(2, 300, 3, 'Please resolve the issue soon.',0, SYSDATETIME(), SYSDATETIME());

SET IDENTITY_INSERT TICKET_COMMENT OFF;

SELECT * FROM TICKET_COMMENT;

INSERT INTO DEPARTMENT (department_name, location)
VALUES ('Technical Support', 'Building D');
SELECT * FROM DEPARTMENT;

INSERT INTO TEAM (department_id, team_name, description)
VALUES (4, 'Hardware Support', 'Hardware maintenance');
SELECT * FROM TEAM;

INSERT INTO USERS(role_id, department_id, first_name, last_name,email, password_hash, phone, is_active)
VALUES(3, 4, 'David', 'Ahmed', 'david@example.com','Hash004', '90000004', 1);
SELECT * FROM USERS;


INSERT INTO TEAM_MEMBER(team_id, user_id, team_role, joined_at, is_active)
VALUES (12, 4, 'Member', GETDATE(), 1);
SELECT * FROM TEAM_MEMBER;

INSERT INTO ASSET(asset_tag, asset_type, serial_number, model,status, assigned_to, purchased_at)
VALUES('PRN-03', 'Printer', 'SN003', 'HP LaserJet','Active', 3, GETDATE());
SELECT * FROM ASSET;

INSERT INTO TICKET(ticket_number, requester_id, team_id, asset_id,title, description, category, priority, status)
VALUES('INC-102', 3, 10,(SELECT asset_id FROM ASSET WHERE asset_tag = 'PRN-03'),'Printer Issue', 'Printer is not working','Hardware', 'High', 'Open');
SELECT * FROM TICKET;

INSERT INTO TICKET(ticket_number, requester_id, team_id, asset_id,title, description, category, priority, status)
VALUES('REQ-103', 3, 11, NULL,'Password Reset', 'Unable to access account','Account', 'Medium', 'Open');
SELECT * FROM TICKET;


INSERT INTO TICKET_SLA(ticket_id, target_response_min, target_resolution_min, breached)
VALUES((SELECT ticket_id FROM TICKET WHERE ticket_number = 'REQ-103'),120, 1440, 0);
SELECT * FROM TICKET_SLA;


INSERT INTO TICKET_COMMENT(ticket_id, user_id, content, is_internal)
VALUES((SELECT ticket_id FROM TICKET WHERE ticket_number = 'INC-102'),2, 'Checking printer drivers.', 1),
((SELECT ticket_id FROM TICKET WHERE ticket_number = 'INC-102'),3, 'Thank you for your support.', 0);
SELECT * FROM TICKET_COMMENT;


SELECT t.ticket_id,t.ticket_number,t.title,t.priority, t.status,u.first_name,u.last_name,tm.team_name
FROM TICKET t JOIN USERS u ON t.requester_id = u.user_id JOIN TEAM tm ON t.team_id = tm.team_id WHERE t.status = 'Open'
AND t.priority = 'High' ORDER BY t.ticket_id;

SELECT ticket_id,COUNT(comment_id) AS comment_count FROM TICKET_COMMENT GROUP BY ticket_id ORDER BY ticket_id;

SELECT a.asset_id,a.asset_tag,a.asset_type,a.status FROM ASSET a
LEFT JOIN TICKET t ON a.asset_id = t.asset_id WHERE t.ticket_id IS NULL
ORDER BY a.asset_id;


UPDATE TICKET
SET status = 'In Progress',updated_at = SYSDATETIME()
WHERE ticket_id = 300;

SELECT * FROM TICKET;

UPDATE TICKET_SLA SET first_response_at = SYSDATETIME()
WHERE ticket_id = 300 AND first_response_at IS NULL;

BEGIN TRANSACTION;

DELETE FROM TICKET_COMMENT
WHERE ticket_id = 301;


DELETE FROM TICKET_SLA
WHERE ticket_id = 301;


DELETE FROM TICKET
WHERE ticket_id = 301;


COMMIT;
