------------------------------------------------------------
--
-- Verifica Lock
-- 
-- Fabio Pelissari
--
------------------------------------------------------------
--PostgreSQL 10
SELECT pid
, query_start
, datname
, client_addr
, coalesce(wait_event_type||'/'||wait_event,'') as wait
, query
, state
FROM pg_stat_activity a
WHERE pid <> pg_backend_pid()
AND state <> 'idle'
ORDER BY query_start desc nulls last

--PostgreSQL 9.5
SELECT datname
, pid
, query
, client_addr
, query_start
FROM pg_stat_activity  a
WHERE pid <> pg_backend_pid() -- Esconder o proprio processo 
AND query <> '<IDLE>'
ORDER BY query_start desc nulls last;

--PostgreSQL 8.4
SELECT datname
, procpid
, current_query
, client_addr
, query_start
, waiting
FROM pg_stat_activity a
WHERE procpid <> pg_backend_pid() -- Esconder o proprio processo
AND current_query <> '<IDLE>'
ORDER BY query_start desc nulls last;