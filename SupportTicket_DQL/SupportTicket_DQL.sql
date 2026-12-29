USE SupportTicket;

SELECT * FROM TICKET;

SELECT company_name AS company_name
FROM CUSTOMER_PROFILE
ORDER BY company_name ASC;


SELECT * FROM TICKET WHERE status = 'Open';

--Tickets from Email or Chat channel
SELECT * FROM TICKET
WHERE channel IN ('Email', 'Chat');

SELECT * FROM TICKET_CATEGORY
WHERE parent_category_id IS NULL;


--oldest first
SELECT * FROM TICKET_MESSAGE
WHERE ticket_id = 100
ORDER BY created_at ASC, message_id ASC;


SELECT * FROM TICKET_MESSAGE WHERE is_internal = 1;


--names starting with L
SELECT * FROM TICKET_CATEGORY
WHERE category_name LIKE 'L%';


--containing letter e
SELECT * FROM CUSTOMER_PROFILE
WHERE company_name LIKE '%e%';

--Attachments ending with .png
SELECT * FROM TICKET_ATTACHMENT
WHERE file_name LIKE '%.png';

SELECT TOP 2 * FROM TICKET
ORDER BY ticket_number DESC;


SELECT TOP 3 * FROM USERS
ORDER BY first_name ASC;