-- mainframe override sql detective work

-- rubric 1: SQL query to find the forum post written in April 2048 that mentions EmptyStack and dad
SELECT *
FROM forum_posts
WHERE date >= '2048-04-01' 
  AND date < '2048-05-01'
  AND content ILIKE '%emptystack%'
  AND content ILIKE '%dad%';

-- rubric 2: SQL query to find the first and last name of the forum post author
SELECT first_name, last_name
FROM forum_accounts
WHERE username = 'smart-money-44';

-- rubric 3: SQL query to find all accounts with the same last name
SELECT *
FROM forum_accounts
WHERE last_name = 'Steele';

-- rubric 4: SQL query to find all employees with the same last name
SELECT *
FROM emptystack_accounts
WHERE last_name = 'Steele';

-- rubric 5: SQL query to find employee message concerning the taxi project (had to search twice lol)
SELECT *
FROM emptystack_messages
WHERE content ILIKE '%taxi%' 
   OR content ILIKE '%self-driving%';
