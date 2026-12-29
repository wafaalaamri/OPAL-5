use DocumentManagement



INSERT INTO ROLE (role_name, description)
VALUES('Admin', 'System Administrator'),('Manager', 'Department Manager'),
('Viewer', 'Document Viewer');

SELECT * FROM ROLE;


INSERT INTO DEPARTMENT(department_name, location)
VALUES('Finance', 'Building A'),('IT', 'Building B');
SELECT * FROM DEPARTMENT;


INSERT INTO USERS(role_id, department_id, first_name,last_name, email, password_hash, is_active)
VALUES(1, 2, 'Ana', 'Smith', 'ana@example.com', 'Hash001', 1),
(2, 1, 'Ben', 'John', 'ben@example.com', 'Hash002', 1),
(3, 1, 'Cara', 'Ali', 'cara@example.com', 'Hash003', 1);

SELECT * FROM USERS;


SET IDENTITY_INSERT USER_GROUP ON;

INSERT INTO USER_GROUP(group_id, group_name, department_id, description)
VALUES(10, 'Finance', 1, 'Finance Department Group'),
(11, 'Auditors', 1, 'Financial Auditors Group');

SET IDENTITY_INSERT USER_GROUP OFF;

SELECT * FROM USER_GROUP;


INSERT INTO GROUP_MEMBER
(group_id, user_id, group_role, joined_at, is_active)
VALUES(10, 2, 'Lead', GETDATE(), 1),(11, 3, 'Member', GETDATE(), 1);

SELECT * FROM GROUP_MEMBER;


SET IDENTITY_INSERT FOLDER ON;

INSERT INTO FOLDER(folder_id, department_id, parent_folder_id,
created_by, folder_name, folder_path, is_public)
VALUES(100, 1, NULL, 2, 'Reports', '/Reports', 0),(102, 2, NULL, 1, 'Policies', '/Policies', 0),
(101, 1, 100, 2, '2026', '/Reports/2026', 0);

SET IDENTITY_INSERT FOLDER OFF;

SELECT * FROM FOLDER;


SET IDENTITY_INSERT DOCUMENT ON;

INSERT INTO DOCUMENT(document_id, folder_id, created_by, title,description, status, current_version_no)
VALUES(200, 101, 2, 'Annual Report','Annual financial report', 'Published', 2),
(201, 102, 1, 'IT Policy','Information technology policy', 'Published', 1);

SET IDENTITY_INSERT DOCUMENT OFF;

SELECT * FROM DOCUMENT;

SET IDENTITY_INSERT DOCUMENT_VERSION ON;

INSERT INTO DOCUMENT_VERSION(version_id, document_id, uploaded_by, version_number,
file_name, file_path, file_type, file_size_bytes,checksum, change_note)
VALUES(300, 200, 2, 1,'Annual_Report_v1.pdf','/Reports/2026/Annual_Report_v1.pdf','PDF', 102400, 'abc', 'Initial version'),
(301, 200, 2, 2,'Annual_Report_v2.pdf','/Reports/2026/Annual_Report_v2.pdf','PDF', 204800, 'def', 'Updated version');

SET IDENTITY_INSERT DOCUMENT_VERSION OFF;

SELECT * FROM DOCUMENT_VERSION;


INSERT INTO DOCUMENT_SHARE
(document_id, user_id, permission_level,shared_by, expires_at, is_active)
VALUES(200, 3, 'view', 2, NULL, 1),(201, 2, 'edit', 1, NULL, 1);

SELECT * FROM DOCUMENT_SHARE;

SET IDENTITY_INSERT DOCUMENT_LOCK ON;

INSERT INTO DOCUMENT_LOCK(lock_id, document_id, locked_by, expires_at, reason)
VALUES(400, 201, 2, NULL, 'Document is being edited');

SET IDENTITY_INSERT DOCUMENT_LOCK OFF;

SELECT * FROM DOCUMENT_LOCK;


INSERT INTO DEPARTMENT (department_name, location)
VALUES ('HR', 'Building C');

INSERT INTO USERS(role_id, department_id, first_name, last_name,
email, password_hash, is_active)
VALUES(2, 3, 'David', 'Ahmed', 'david@example.com', 'Hash004', 1);

INSERT INTO USER_GROUP(group_name, department_id, description)
VALUES ('HR Team', 3, 'Human Resources Group');

INSERT INTO GROUP_MEMBER(group_id, user_id, group_role, joined_at, is_active)
VALUES (12, 4, 'Lead', GETDATE(), 1);

INSERT INTO FOLDER(department_id, parent_folder_id, created_by,folder_name, folder_path, is_public)
VALUES(3, NULL, 4, 'HR Documents', '/HR Documents', 0);

INSERT INTO FOLDER(department_id, parent_folder_id, created_by,folder_name, folder_path, is_public)
VALUES(3, 103, 4, 'Employees', '/HR Documents/Employees', 0);

SELECT * FROM FOLDER;



INSERT INTO DOCUMENT(folder_id, created_by, title, description,status, current_version_no)
VALUES(104, 4, 'Employee Handbook','Employee rules and regulations', 'Draft', 1);

SELECT * FROM DOCUMENT;

INSERT INTO DOCUMENT_VERSION(document_id, uploaded_by, version_number,
file_name, file_path, file_type, file_size_bytes,checksum, change_note)
VALUES(202, 4, 1, 'Handbook_v1.pdf','/HR Documents/Employees/Handbook_v1.pdf',
'PDF', 102400, 'ghi', 'First version'),
(202, 4, 2, 'Handbook_v2.pdf','/HR Documents/Employees/Handbook_v2.pdf',
'PDF', 204800, 'jkl', 'Second version');

SELECT * FROM DOCUMENT_VERSION;



INSERT INTO DOCUMENT_SHARE(document_id, user_id, permission_level,shared_by, expires_at, is_active)
VALUES(202, 2, 'edit', 4, NULL, 1),(202, 3, 'view', 4, NULL, 1);

SELECT * FROM DOCUMENT_SHARE;

INSERT INTO DOCUMENT_LOCK(document_id, locked_by, expires_at, reason)
VALUES(202, 4, NULL, 'Updating employee handbook');
SELECT * FROM DOCUMENT_LOCK;


SELECT p.folder_name AS parent_folder,c.folder_name AS child_folder
FROM FOLDER c JOIN FOLDER p ON c.parent_folder_id = p.folder_id;

SELECT p.folder_name, c.folder_name
FROM FOLDER c JOIN FOLDER p ON c.parent_folder_id = p.folder_id;



SELECT d.title, f.folder_name, COUNT(v.version_id) AS version_count
FROM DOCUMENT d JOIN FOLDER f ON d.folder_id = f.folder_id
LEFT JOIN DOCUMENT_VERSION v ON d.document_id = v.document_id
GROUP BY d.document_id, d.title, f.folder_name;


SELECT document_id, version_number, file_name FROM DOCUMENT_VERSION v
WHERE version_number = (
    SELECT MAX(version_number)
    FROM DOCUMENT_VERSION
    WHERE document_id = v.document_id
);


SELECT d.title, s.permission_level FROM DOCUMENT d
JOIN DOCUMENT_SHARE s ON d.document_id = s.document_id
WHERE s.user_id = 3 AND s.is_active = 1;

SELECT d.title, u.first_name AS lock_owner
FROM DOCUMENT_LOCK l JOIN DOCUMENT d ON l.document_id = d.document_id
JOIN USERS u ON l.locked_by = u.user_id;


BEGIN TRANSACTION;

UPDATE DOCUMENT
SET description = 'Updated Human Resources Policy'
WHERE document_id = 207;

COMMIT TRANSACTION;


BEGIN TRANSACTION;

INSERT INTO DOCUMENT_SHARE
(document_id, user_id, permission_level,
shared_by, expires_at, is_active)
VALUES
(207, 3, 'view', 4, NULL, 1);

ROLLBACK TRANSACTION;


SELECT * FROM DOCUMENT
WHERE document_id = 207;

SELECT * FROM DOCUMENT_SHARE
WHERE document_id = 207;
