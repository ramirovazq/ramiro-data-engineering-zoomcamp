--Total Server Fleet Uptime in Full Days
-- 
--
--Using the 'playground.sessions' table, write a SQL query to calculate the total uptime of the server fleet in full days. The table records each server's start and stop times as separate entries. The total uptime ('total_uptime_days') is defined as the sum of all periods during which any server was running, represented as a single integer value for the total number of full days. Assume each 'start' session_status has a corresponding 'stop' status, and sessions do not overlap for the same server.
--These are the tables to query for this question:
--playground.sessions
--
--    session_id int
--    session_time date
--    session_status string
--
--Your answer should include these columns:
--
--    total_uptime_days integer

-- FIRST ATTEMPT
WITH max_session_stops AS (
SELECT 
  SESSION_ID AS session_id_max,
  MAX(session_time) AS max_session_time
FROM playground.sessions
WHERE session_status = 'stop'
GROUP BY SESSION_ID
) min_sessions_starts AS (
SELECT 
  SESSION_ID as session_id_min,
  MIN(session_time) min_session_time
FROM playground.sessions
WHERE session_status = 'start'
GROUP BY SESSION_ID
)
SELECT
  *
FROM max_session_stops mx
LEFT JOIN min_session_starts mn
ON mx.session_id_max = mn.session_id_min

-- SECOND ATTEMPT USING LEAD FUNCTION
with sessions_with_lead as (                         
  select                                               
    *,                                                   
    lead(session_time) over (                            
        partition by session_id                          
        order by session_time, session_status            
    ) as next_session_time                               
  FROM playground.sessions                             
), sessions_with_total_days as (                     
  select                                               
    session_id,                                          
    session_time,                                        
    next_session_time,                                   
    next_session_time - session_time as total_days       
  from sessions_with_lead                              
  where session_status = 'start'                       
)                                                    
select                                               
  *,                                                   
  case                                                 
      when total_days = 0 then 1                       
      else total_days                                  
  end                                                  
from sessions_with_total_days                        
                                                     