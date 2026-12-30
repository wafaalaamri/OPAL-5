USE DocumentManagement

SELECT d.title, f.folder_name FROM DOCUMENT d
INNER JOIN FOLDER f ON d.folder_id = f.folder_id;

SELECT d.title, f.folder_name, dp.department_name FROM DOCUMENT d
INNER JOIN FOLDER f ON d.folder_id = f.folder_id INNER JOIN DEPARTMENT dp
ON f.department_id = dp.department_id;


SELECT f.folder_name, d.title FROM FOLDER f LEFT JOIN DOCUMENT d ON f.folder_id = d.folder_id;


SELECT f.folder_name FROM FOLDER f LEFT JOIN DOCUMENT d ON f.folder_id = d.folder_id
WHERE d.document_id IS NULL;

SELECT u.email, s.permission_level FROM DOCUMENT_SHARE s
RIGHT JOIN USERS u ON s.user_id = u.user_id;


SELECT f.folder_name, d.title FROM FOLDER f
FULL OUTER JOIN DOCUMENT d ON f.folder_id = d.folder_id;


SELECT r.role_name, dp.department_name FROM ROLE r CROSS JOIN DEPARTMENT dp
ORDER BY r.role_name, dp.department_name;


SELECT f.folder_name AS child_folder,p.folder_name AS parent_folder FROM FOLDER f
INNER JOIN FOLDER p ON f.parent_folder_id = p.folder_id;

SELECT g.group_name, u.email AS member_email, m.group_role FROM GROUP_MEMBER m
INNER JOIN USER_GROUP g ON m.group_id = g.group_id INNER JOIN USERS u ON m.user_id = u.user_id;


SELECT d.title, v.version_number,u.email,dp.department_name FROM DOCUMENT_VERSION v
INNER JOIN DOCUMENT d ON v.document_id = d.document_id
INNER JOIN USERS u ON v.uploaded_by = u.user_id
INNER JOIN DEPARTMENT dp ON u.department_id = dp.department_id;


SELECT d.title,u1.email,u2.email FROM DOCUMENT d
LEFT JOIN DOCUMENT_SHARE s ON d.document_id = s.document_id
LEFT JOIN USERS u1 ON s.user_id = u1.user_id
LEFT JOIN DOCUMENT_LOCK l ON d.document_id = l.document_id
LEFT JOIN USERS u2 ON l.locked_by = u2.user_id;




SELECT d.title, u.email,s.permission_level FROM DOCUMENT d 
LEFT JOIN DOCUMENT_SHARE s ON d.document_id = s.document_id
AND s.is_active = 1 LEFT JOIN USERS u ON s.user_id = u.user_id;


