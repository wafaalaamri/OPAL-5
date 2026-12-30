use HelpDesk

SELECT t.ticket_number, m.team_name FROM TICKET t
INNER JOIN TEAM m ON t.team_id = m.team_id;


SELECT t.ticket_number, m.team_name, d.department_name FROM TICKET t INNER JOIN TEAM m ON t.team_id = m.team_id
INNER JOIN DEPARTMENT d ON m.department_id = d.department_id;

SELECT m.team_name, t.ticket_number FROM TEAM m
LEFT JOIN TICKET t ON m.team_id = t.team_id;


SELECT m.team_name FROM TEAM m LEFT JOIN TICKET t ON m.team_id = t.team_id
WHERE t.ticket_id IS NULL;


SELECT u.email, a.ticket_id FROM TICKET_ASSIGNMENT a
RIGHT JOIN USERS u ON a.technician_id = u.user_id;

SELECT m.team_name, t.ticket_number FROM TEAM m
FULL OUTER JOIN TICKET t ON m.team_id = t.team_id;



SELECT m.team_name, r.role_name FROM TEAM m CROSS JOIN ROLE r
ORDER BY m.team_name, r.role_name;


SELECT u1.email AS user1_email,u2.email AS user2_email,u1.role_id
FROM USERS u1 INNER JOIN USERS u2 ON u1.role_id = u2.role_id AND u1.user_id < u2.user_id;

SELECT tm.team_name, u.email, m.team_role FROM TEAM_MEMBER m
INNER JOIN TEAM tm ON m.team_id = tm.team_id INNER JOIN USERS u ON m.user_id = u.user_id;


SELECT t.ticket_number, m.team_name, u.email,a.responsibility AS assignment_role
FROM TICKET t INNER JOIN TEAM m ON t.team_id = m.team_id 
INNER JOIN TICKET_ASSIGNMENT a ON t.ticket_id = a.ticket_id
INNER JOIN USERS u ON a.technician_id = u.user_id;



SELECT t.ticket_number, a.asset_tag, s.breached FROM TICKET t LEFT JOIN ASSET a ON t.asset_id = a.asset_id
LEFT JOIN TICKET_SLA s ON t.ticket_id = s.ticket_id;


SELECT t.ticket_number, c.content,u.email FROM TICKET t LEFT JOIN TICKET_COMMENT c
ON t.ticket_id = c.ticket_id AND c.is_internal = 1 LEFT JOIN USERS u ON c.user_id = u.user_id;



