USE HelpDesk;

SELECT * FROM TICKET;


-- Ticket numbers with alias sorted A to Z
SELECT ticket_number AS ticket_no
FROM TICKET
ORDER BY ticket_number ASC;

SELECT * FROM TICKET
WHERE status = 'Open';


-- Open tickets with High or Critical priority
SELECT * FROM TICKET
WHERE status = 'Open'
AND priority IN ('High', 'Critical');

SELECT * FROM TICKET
WHERE asset_id IS NULL;


-- Ticket numbers starting with INC
SELECT * FROM TICKET
WHERE ticket_number LIKE 'INC%';

--Asset tags ending with 02
SELECT * FROM ASSET
WHERE asset_tag LIKE '%02';


--Users whose first name contains a
SELECT * FROM USERS
WHERE first_name LIKE '%a%';

SELECT * FROM ASSET
WHERE status = 'Active'
AND assigned_to IS NULL;


SELECT sla_id, target_response_min, target_resolution_min
FROM TICKET_SLA
WHERE breached = 1;


--TOP 2 newest tickets
SELECT TOP 2 * FROM TICKET
ORDER BY ticket_id DESC;


--TOP 1 SLA with lowest response target
SELECT TOP 1 * FROM TICKET_SLA
WHERE target_response_min IS NOT NULL
ORDER BY target_response_min ASC;