USE SupportTicket

SELECT COUNT(*) AS ticket_count FROM TICKET;

SELECT COUNT(*) AS ticket_count FROM TICKET WHERE status = 'Open';

SELECT COUNT(DISTINCT requester_id) AS requester_count FROM TICKET;

SELECT category_id, COUNT(*) AS ticket_count FROM TICKET
GROUP BY category_id ORDER BY ticket_count DESC, category_id ASC;


SELECT MIN(tag_id) AS min_tag,MAX(tag_id) AS max_tag FROM TICKET_TAG;

SELECT ticket_id, COUNT(*) AS tag_count FROM TICKET_TAG
GROUP BY ticket_id HAVING COUNT(*) > 1;

SELECT category_id, COUNT(*) AS ticket_count FROM TICKET WHERE status = 'Open'
GROUP BY category_id;

SELECT category_id, COUNT(*) AS ticket_count FROM TICKET
GROUP BY category_id HAVING COUNT(*) > 1;


SELECT category_id, COUNT(*) AS ticket_count FROM TICKET
GROUP BY category_id ORDER BY ticket_count DESC, category_id ASC;

SELECT c.category_id,t.ticket_number FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON c.category_id = t.category_id
WHERE t.status = 'Open';


SELECT c.category_id,t.ticket_number FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON c.category_id = t.category_id
AND t.status = 'Open';


SELECT TOP 2 category_id, COUNT(*) AS ticket_count FROM TICKET
GROUP BY category_id ORDER BY ticket_count DESC, category_id ASC;

SELECT c.category_id, COUNT(*) AS ticket_count FROM TICKET_CATEGORY c
JOIN TICKET t ON t.category_id = c.category_id GROUP BY c.category_id
HAVING COUNT(*) > 1;


