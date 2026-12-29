USE SupportTicket



INSERT INTO ROLE ( role_name, description)
VALUES('Admin', 'System Administrator'),('Agent', 'Support Agent'),
('Customer', 'Customer User');
SELECT * FROM ROLE;



INSERT INTO USERS(role_id, first_name, last_name,
email, password_hash, is_active)
VALUES(2, 'Ana', 'Smith', 'ana@example.com', 'Hash001', 1),
( 2, 'Ben', 'John', 'ben@example.com', 'Hash002', 1),
(3, 'Cara', 'Ali', 'cara@example.com', 'Hash003', 1),
(3, 'Dan', 'Ahmed', 'dan@example.com', 'Hash004', 1);

SELECT * FROM USERS;



SET IDENTITY_INSERT CUSTOMER_PROFILE ON;

INSERT INTO CUSTOMER_PROFILE(profile_id, user_id, company_name)
VALUES(10, 3, 'Acme'),(11, 4, 'Globex');

SET IDENTITY_INSERT CUSTOMER_PROFILE OFF;

SELECT * FROM CUSTOMER_PROFILE;




INSERT INTO TICKET_CATEGORY(category_name, parent_category_id)
VALUES('Billing', NULL),('Invoice', 1),('Technical', NULL);

SELECT * FROM TICKET_CATEGORY;



SET IDENTITY_INSERT TICKET ON;

INSERT INTO TICKET(ticket_id, ticket_number, requester_id, category_id,
subject, description, channel, priority, status, closed_at)
VALUES(100, 'T-100', 3, 2,'Invoice Issue', 'Incorrect invoice amount','Email', 'High', 'Open', NULL),
(101, 'T-101', 4, 3,'Technical Issue', 'Unable to access system','Web', 'Low', 'Closed', SYSDATETIME());



SET IDENTITY_INSERT TICKET OFF;

SELECT * FROM TICKET;



INSERT INTO TICKET_ASSIGNMENT(ticket_id, agent_id, assigned_by, responsibility)
VALUES(100, 1, 1, 'Owner'),(101, 2, 1, 'Owner');

SELECT * FROM TICKET_ASSIGNMENT;


INSERT INTO TAG (tag_name)
VALUES('urgent'),('billing'),('vip');


SELECT * FROM TAG;


INSERT INTO TICKET_TAG(ticket_id, tag_id, tagged_by)
VALUES(100, 1, 1),(100, 2, 1),(101, 3, 2);

SELECT * FROM TICKET_TAG;


INSERT INTO TICKET_MESSAGE(ticket_id, author_id, message_body, is_internal)
VALUES(100, 3, 'Please check my invoice.', 0),(100, 1, 'Checking the invoice details.', 1);

SELECT * FROM TICKET_MESSAGE;



INSERT INTO TICKET_ATTACHMENT(message_id, uploaded_by,file_name, file_path, file_type, file_size_bytes)
VALUES(1, 3, 'invoice.pdf','/attachments/invoice.pdf', 'PDF', 102400),
(2, 1, 'notes.txt','/attachments/notes.txt', 'TXT', 1024);


SELECT * FROM TICKET_ATTACHMENT;


INSERT INTO USERS(role_id, first_name, last_name, email, password_hash, is_active)
VALUES(3, 'David', 'Ahmed', 'david@example.com', 'Hash005', 1);

INSERT INTO CUSTOMER_PROFILE(user_id, company_name)
VALUES((SELECT user_id FROM USERS WHERE email = 'david@example.com'),'ABC Company');

SELECT * FROM USERS;
SELECT * FROM CUSTOMER_PROFILE;


INSERT INTO TICKET_CATEGORY(category_name, parent_category_id)
VALUES ('Software', NULL);

INSERT INTO TICKET_CATEGORY(category_name, parent_category_id)
VALUES('Installation',(SELECT category_id FROM TICKET_CATEGORY
WHERE category_name = 'Software'));

SELECT * FROM TICKET_CATEGORY;

INSERT INTO TICKET(ticket_number, requester_id, category_id, subject,
description, channel, priority, status)
VALUES('T-102', 3, 2, 'Payment Issue','Unable to complete payment', 'Email', 'High', 'Open');

SELECT * FROM TICKET;


INSERT INTO TICKET_ASSIGNMENT(ticket_id, agent_id, assigned_by, responsibility)
VALUES((SELECT ticket_id FROM TICKET WHERE ticket_number = 'T-102'),1, 1, 'Owner'),
((SELECT ticket_id FROM TICKET WHERE ticket_number = 'T-102'),2, 1, 'Helper');

SELECT * FROM TICKET_ASSIGNMENT;

INSERT INTO TAG (tag_name)
VALUES ('payment');

INSERT INTO TICKET_TAG(ticket_id, tag_id, tagged_by)
VALUES(100, (SELECT tag_id FROM TAG WHERE tag_name = 'payment'), 1),
(101, (SELECT tag_id FROM TAG WHERE tag_name = 'payment'), 2);

SELECT * FROM TAG;
SELECT * FROM TICKET_TAG;

INSERT INTO TICKET_ATTACHMENT(message_id, uploaded_by, file_name,file_path, file_type, file_size_bytes)
VALUES(1, 3, 'payment.pdf','/attachments/payment.pdf', 'PDF', 204800);

SELECT * FROM TICKET_ATTACHMENT;


SELECT t.ticket_number, u.email, c.category_name,
COUNT(a.agent_id) AS agent_count FROM TICKET t JOIN USERS u ON t.requester_id = u.user_id
JOIN TICKET_CATEGORY c ON t.category_id = c.category_id LEFT JOIN TICKET_ASSIGNMENT a ON t.ticket_id = a.ticket_id
GROUP BY t.ticket_id, t.ticket_number, u.email, c.category_name;


SELECT t.ticket_number, COUNT(tt.tag_id) AS tag_count FROM TICKET t
LEFT JOIN TICKET_TAG tt ON t.ticket_id = tt.ticket_id GROUP BY t.ticket_id, t.ticket_number;

SELECT message_id, author_id, message_body,is_internal, created_at
FROM TICKET_MESSAGE WHERE ticket_id = 100 ORDER BY created_at, message_id;


UPDATE TICKET
SET closed_at = SYSDATETIME() WHERE status = 'Closed'
AND closed_at IS NULL;

SELECT * FROM TICKET
WHERE status = 'Closed';


BEGIN TRANSACTION;

INSERT INTO TICKET(ticket_number, requester_id, category_id, subject,
description, channel, priority, status)
VALUES('T-103', 4, 3, 'Login Issue','Unable to login', 'Web', 'High', 'Open');

INSERT INTO TICKET_ASSIGNMENT(ticket_id, agent_id, assigned_by, responsibility)
VALUES((SELECT ticket_id FROM TICKET WHERE ticket_number = 'T-103'),1, 1, 'Owner');

INSERT INTO TICKET_TAG(ticket_id, tag_id, tagged_by)
VALUES((SELECT ticket_id FROM TICKET WHERE ticket_number = 'T-103'),1, 1);

COMMIT TRANSACTION;