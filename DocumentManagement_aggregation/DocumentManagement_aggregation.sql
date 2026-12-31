USE DocumentManagement


SELECT COUNT(*) AS document_count FROM DOCUMENT;

SELECT COUNT(*) AS document_count FROM DOCUMENT WHERE current_version_no > 0;

SELECT COUNT(DISTINCT created_by) AS creator_count FROM DOCUMENT;

SELECT folder_id, COUNT(*) AS document_count FROM DOCUMENT
GROUP BY folder_id ORDER BY document_count DESC, folder_id ASC;


SELECT MIN(current_version_no) AS min_version,MAX(current_version_no) AS max_version
FROM DOCUMENT;


SELECT document_id, AVG(version_number * 1.0) AS avg_version
FROM DOCUMENT_VERSION GROUP BY document_id;

SELECT document_id, AVG(version_number * 1.0) AS avg_version FROM DOCUMENT_VERSION
GROUP BY document_id HAVING AVG(version_number * 1.0) > 1;

SELECT document_id, COUNT(*) AS version_count FROM DOCUMENT_VERSION
WHERE version_number >= 2 GROUP BY document_id;



SELECT document_id, COUNT(*) AS version_count FROM DOCUMENT_VERSION
GROUP BY document_id HAVING COUNT(*) > 1;


SELECT folder_id, COUNT(*) AS document_count FROM DOCUMENT
GROUP BY folder_id ORDER BY document_count DESC, folder_id ASC;

SELECT f.folder_id, f.folder_name, d.title FROM FOLDER f LEFT JOIN DOCUMENT d
ON f.folder_id = d.folder_id WHERE d.title LIKE 'A%';


SELECT f.folder_id, f.folder_name, d.title FROM FOLDER f LEFT JOIN DOCUMENT d
ON f.folder_id = d.folder_id AND d.title LIKE 'A%';

SELECT TOP 2 folder_id, COUNT(*) AS document_count FROM DOCUMENT GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;


SELECT d.folder_id, COUNT(*) AS document_count FROM DOCUMENT d
GROUP BY d.folder_id HAVING COUNT(*) > 0;