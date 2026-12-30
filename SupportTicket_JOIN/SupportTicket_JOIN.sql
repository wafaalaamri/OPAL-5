USE SupportTicket

SELECT t.ticket_number, c.category_name FROM TICKET t
INNER JOIN TICKET_CATEGORY c ON t.category_id = c.category_id;


SELECT t.ticket_number, u.email, a.responsibility FROM TICKET t
INNER JOIN TICKET_ASSIGNMENT a ON t.ticket_id = a.ticket_id INNER JOIN USERS u ON a.agent_id = u.user_id;


SELECT c.category_name, t.ticket_number FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON c.category_id = t.category_id;

SELECT c.category_name FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON c.category_id = t.category_id WHERE t.ticket_id IS NULL;


SELECT g.tag_name, t.ticket_id FROM TICKET_TAG t RIGHT JOIN TAG g ON t.tag_id = g.tag_id;

SELECT c.category_name, t.ticket_number FROM TICKET_CATEGORY c
FULL OUTER JOIN TICKET t ON c.category_id = t.category_id;


SELECT t.tag_name, r.role_name FROM TAG t CROSS JOIN ROLE r
ORDER BY t.tag_name, r.role_name;

SELECT c.category_name,p.category_name  FROM TICKET_CATEGORY c 
INNER JOIN TICKET_CATEGORY p ON c.parent_category_id = p.category_id;


SELECT t.ticket_number, g.tag_name FROM TICKET_TAG tt
INNER JOIN TICKET t ON tt.ticket_id = t.ticket_id INNER JOIN TAG g ON tt.tag_id = g.tag_id;

SELECT t.ticket_number, u.email,cp.company_name, c.category_name
FROM TICKET t INNER JOIN USERS u ON t.requester_id = u.user_id
INNER JOIN CUSTOMER_PROFILE cp ON u.user_id = cp.user_id
INNER JOIN TICKET_CATEGORY c ON t.category_id = c.category_id;


SELECT m.message_id, m.message_body, t.ticket_number,u.email, a.file_name
FROM TICKET_MESSAGE m INNER JOIN TICKET t ON m.ticket_id = t.ticket_id
INNER JOIN USERS u ON m.author_id = u.user_id
LEFT JOIN TICKET_ATTACHMENT a ON m.message_id = a.message_id;


SELECT t.ticket_number, m.message_id, m.message_body
FROM TICKET t LEFT JOIN TICKET_MESSAGE m ON t.ticket_id = m.ticket_id AND m.is_internal = 0;


