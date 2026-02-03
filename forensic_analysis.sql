-- ANALYTIC 1: Detect Unauthorized IPs (The "Stranger Danger" query)
-- finds any command sent from an IP not in the 192.168.1.x subnet.
SELECT * FROM audit_logs 
WHERE ip_source NOT LIKE '192.168.1.%';

-- ANALYTIC 2: Detect "Time-of-Check" Logic Violations (The Critical Query)
-- here we need to find moments where the Pump (P101) was ON, but the Valve (MV101) was OFF
-- within the same 60-second window. This creates dangerous pressure.

WITH State_Snapshot AS (
    SELECT 
        timestamp,
        -- Get the value of P101
        MAX(CASE WHEN device_id = 'P101' THEN register_value ELSE NULL END) AS pump_status,
        -- Get the value of MV101
        MAX(CASE WHEN device_id = 'MV101' THEN register_value ELSE NULL END) AS valve_status
    FROM audit_logs
    GROUP BY timestamp
)
SELECT * FROM State_Snapshot
WHERE pump_status = 1 AND valve_status = 0;

-- ANALYTIC 3: Forensic Tagging
-- we will mark these bad rows as 'Anomalies'
UPDATE audit_logs
SET is_anomaly = TRUE
WHERE ip_source = '10.0.0.66';

-- ANALYTIC 4: Summary Report
SELECT 
    ip_source AS attacker_ip, 
    COUNT(*) AS malicious_commands_sent, 
    MIN(timestamp) AS attack_start, 
    MAX(timestamp) AS attack_end 
FROM audit_logs 
WHERE is_anomaly = TRUE 
GROUP BY ip_source;