USE DocumentManagement;

SELECT * FROM USERS;

SELECT folder_name AS folder_name
FROM FOLDER
ORDER BY folder_name ASC;

SELECT * FROM FOLDER
WHERE parent_folder_id IS NULL;

SELECT * FROM FOLDER WHERE department_id = 1;

SELECT * FROM DOCUMENT WHERE created_by = 2
ORDER BY title ASC;


-- version greater than 0
SELECT * FROM DOCUMENT
WHERE current_version_no > 0;


SELECT * FROM DOCUMENT WHERE title LIKE 'A%';

--containing the letter o
SELECT * FROM DOCUMENT WHERE title LIKE '%o%';


--ending with n
SELECT * FROM USERS WHERE first_name LIKE '%n';


SELECT * FROM DOCUMENT_SHARE WHERE permission_level = 'view'
ORDER BY document_id ASC;


SELECT TOP 2 * FROM DOCUMENT
ORDER BY current_version_no DESC;

SELECT TOP 1 * FROM DOCUMENT_VERSION WHERE document_id = 200
ORDER BY version_number DESC;