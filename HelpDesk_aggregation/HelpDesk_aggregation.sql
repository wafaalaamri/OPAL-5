USE HelpDesk;


SELECT COUNT(*) AS ticket_count FROM TICKET;


SELECT COUNT(*) AS open_ticket_count FROM TICKET WHERE status = 'Open';

SELECT COUNT(DISTINCT requester_id) FROM TICKET;

SELECT team_id, COUNT(team_id) AS ticket_count FROM TICKET GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;

SELECT MIN(target_response_min) AS min_response,MAX(target_response_min) AS max_response
FROM TICKET_SLA;


SELECT ticket_id FROM TICKET_ASSIGNMENT GROUP BY ticket_id
HAVING COUNT(ticket_id) > 1;

SELECT team_id, COUNT(*) AS ticket_count FROM TICKET
WHERE priority IN ('High', 'Critical') GROUP BY team_id;

SELECT team_id FROM TICKET GROUP BY team_id  HAVING COUNT(team_id) > 1;


SELECT team_id, COUNT(*) AS ticket_count FROM TICKET GROUP BY team_id
ORDER BY ticket_count DESC, team_id DESC;

SELECT m.team_id,COUNT(t.ticket_id) AS ticket_count
FROM TEAM m LEFT JOIN TICKET t ON m.team_id = t.team_id
AND t.status = 'Open' GROUP BY m.team_id;


SELECT team_id, COUNT(*) AS ticket_count FROM TICKET GROUP BY team_id HAVING COUNT(*) >= 1
ORDER BY ticket_count DESC, team_id;


--SELECT t.team_id, COUNT(*) AS ticket_count FROM TICKET t WHERE ticket_count > 1 GROUP BY t.team_id;
--fail happens because WHERE executes before GROUP BY and SELECT. 
--and ticket_count is not available yet.

SELECT t.team_id, COUNT(*) AS ticket_count FROM TICKET t
GROUP BY t.team_id HAVING COUNT(*) > 1;