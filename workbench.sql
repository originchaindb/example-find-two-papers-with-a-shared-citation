-- Find two papers with a shared citation
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.papers (id TEXT PRIMARY KEY, parent TEXT);

INSERT INTO unishop.papers VALUES ('Cloud', 'Data'), ('Rain', 'Data'), ('Wind', 'Maps'), ('Data', NULL), ('Maps', NULL);

SELECT id, parent
FROM unishop.papers
WHERE id = 'Cloud';

SELECT a.id, b.id
FROM unishop.papers a
JOIN unishop.papers b ON a.parent = b.parent
WHERE a.id = 'Cloud'
AND b.id <> a.id;
